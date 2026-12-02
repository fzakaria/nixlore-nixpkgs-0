From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: fix agent startup on Linux
Date: Wed, 02 Dec 2026 18:42:49 +0000
Message-ID: <589441.c7355040901@nixpkgs.nixlore.dev>
In-Reply-To: <589441@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441#issuecomment-7355040901
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this would be better to do in `.overrideAttrs`. I had a similar issue with `devin-desktop` and needed to amend `postFixup`; `.overrideAttrs` was much cleaner than trying to add additional hooks or parameters to `generic.nix`. https://github.com/NixOS/nixpkgs/blob/c555305170f8bdcc9d420912c04cdf3d6d61d08c/pkgs/by-name/de/devin-desktop/package.nix#L60-L83
