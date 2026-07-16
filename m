From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Thu, 16 Jul 2026 15:24:27 +0000
Message-ID: <516682.rc3596754416@nixpkgs.nixlore.dev>
In-Reply-To: <516682.r4715240379@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev> <516682.r4715240379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#discussion_r3596754416
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2484,6 +2484,8 @@ with pkgs;
>  
>    limine-full = limine.override { enableAll = true; };
>  
> +  logseq = logseq_2;

Any change where the `logseq` version becomes ≥ 2.x (MD to DB) is a breaking change and [would not be backportable](https://github.com/NixOS/nixpkgs/blob/a5d1779f51074b3a9950d2a27e335e3075e8257b/CONTRIBUTING.md#changes-acceptable-for-releases).
