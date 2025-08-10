From: "astra90x" <astra90x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vista-fonts: Strip bitmaps out of Calibri and Cambria fonts
Date: Sun, 10 Aug 2025 08:27:52 +0000
Message-ID: <431335.c3172466350@nixpkgs.nixlore.dev>
In-Reply-To: <431335@nixpkgs.nixlore.dev>
References: <431335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431335#issuecomment-3172466350
X-GitHub-Login: astra90x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was originally trying to fix the issue myself with fontconfig, the problem I seemed to ran into was that `fonts.fontconfig.allowBitmaps` was overriding `fonts.fontconfig.localConf` no matter what the value was, so there's no way to selectively disable bitmaps. It's possible I was misinterpreting how the font matching rules were getting interpreted but I thought it'd be both easier and better to just fix the issue for everyone for good instead.

That said, if fontconfig works how I think it does, I could definitely see value in creating a way to add font rules with higher priority.
