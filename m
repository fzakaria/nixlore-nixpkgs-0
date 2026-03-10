From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] xencelabs: init at 1.3.4-26
Date: Tue, 10 Mar 2026 22:32:47 +0000
Message-ID: <486455.c4034896737@nixpkgs.nixlore.dev>
In-Reply-To: <486455@nixpkgs.nixlore.dev>
References: <486455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486455#issuecomment-4034896737
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried running nixpkgs-review on the PR, and it gave me this:
```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "xorg" at /home/USER/.cache/nixpkgs-review/pr-486455/nixpkgs/pkgs/by-name/xe/xencelabs/package.nix:8, did you mean "bore", "bork" or "cog"?'
```
Which is strange because the xorg build input seems to work fine when i build the package locally.
