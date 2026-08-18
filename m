From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-crontab: modernize
Date: Tue, 18 Aug 2026 15:26:14 +0000
Message-ID: <548699.rc3805501882@nixpkgs.nixlore.dev>
In-Reply-To: <548699.rc3702861745@nixpkgs.nixlore.dev>
References: <548699@nixpkgs.nixlore.dev> <548699.rc3702861745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548699#discussion_r3805501882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3695,8 +3693,6 @@ self: super: with self; {
>  
>    cronsim = callPackage ../development/python-modules/cronsim { };

Adding an alias would be misleading as [`crontab`](https://pypi.org/project/crontab/) (https://github.com/josiahcarlson/parse-crontab) is a different module. Thus, if one starts using `crontab` then there are failures.
