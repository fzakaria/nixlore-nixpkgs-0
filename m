From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce4-settings: enable strictDeps
Date: Thu, 16 Apr 2026 09:51:36 +0000
Message-ID: <509698.c4259074597@nixpkgs.nixlore.dev>
In-Reply-To: <509698@nixpkgs.nixlore.dev>
References: <509698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509698#issuecomment-4259074597
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, should be fixed now.

`bashNonInteractive` is needed to automagically patch a shebang - I've added the specifics to the commit message.
If there's a smarter way to do it let me know.
