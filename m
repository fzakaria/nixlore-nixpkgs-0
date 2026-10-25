From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: 12.1.4 -> 12.2
Date: Sun, 25 Oct 2026 12:34:21 +0000
Message-ID: <578761.rc4370853390@nixpkgs.nixlore.dev>
In-Reply-To: <578761.rc4370847900@nixpkgs.nixlore.dev>
References: <578761@nixpkgs.nixlore.dev> <578761.rc4370847900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578761#discussion_r4370853390
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -15,12 +15,13 @@
> [...]
> +  nix-update-script,
>  }:
>  
>  let
>    pkg_path = "$out/lib/ghidra";
>    pname = "ghidra";
> -  version = "12.1.4";
> +  version = "12.2";

No, they never put the final .0 (it was the same for 12.1 and 12.0: https://github.com/NationalSecurityAgency/ghidra/releases)
