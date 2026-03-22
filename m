From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: fix darwin build
Date: Sun, 22 Mar 2026 00:23:23 +0000
Message-ID: <501797.c4105003791@nixpkgs.nixlore.dev>
In-Reply-To: <501797@nixpkgs.nixlore.dev>
References: <501797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501797#issuecomment-4105003791
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is weird, I've had 2 people build it and it just worked. Not sure why this check was different @SuperSandroBot I'll do some digging. Strip should definitely _not_ run on the icon file.

I disabled stripping in the overlay as a temp fix as I couldn’t get it to build without doing that on aarch64 Darwin
