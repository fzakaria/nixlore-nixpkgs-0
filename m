From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: wrong timezone
Date: Tue, 31 Mar 2026 21:44:20 +0000
Message-ID: <505374.c4165777645@nixpkgs.nixlore.dev>
In-Reply-To: <505374@nixpkgs.nixlore.dev>
References: <505374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505374#issuecomment-4165777645
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes that's no good. If you are getting a problem with the app image & the problem is likely with `services.tzupdate`, per [this issue](https://github.com/NixOS/nixpkgs/issues/499098), then the good news is its not the `beeper` nixpkg.

Can you run through the steps in that issue to make sure its not system-wide? Once we rule that out we can ask the beeper team to take a look. The `electron` comment here makes me think it's affecting all electron apps: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4164360317
