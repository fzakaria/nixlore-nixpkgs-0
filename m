From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {ebtks,n3,inormalize}: update and fix build with CMake >= 4
Date: Sun, 30 Nov 2025 10:44:58 +0000
Message-ID: <464751.rc2573577682@nixpkgs.nixlore.dev>
In-Reply-To: <464751.patch.6f79134a20d9@nixpkgs.nixlore.dev>
References: <464751@nixpkgs.nixlore.dev> <464751.patch.6f79134a20d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464751#discussion_r2573577682
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/ebtks/package.nix b/pkgs/by-name/eb/ebtks/package.nix
> @@ -8,35 +8,25 @@
> [...]
> +  version = "1.6.40-unstable-2025-05-06";
>  
>    src = fetchFromGitHub {
>      owner = "BIC-MNI";
>      repo = "EBTKS";
> -    rev = "67e4e197d8a32d6462c9bdc7af44d64ebde4fb5c";
> -    hash = "sha256-+MIRE2NdRH7IQrstK3WRqft6l9I+UGD6j0G7Q6LhOKg=";
> +    rev = "7317b54d79bd7d80b5361dc44a7966709d9a8b36";

Diff: https://github.com/BIC-MNI/EBTKS/compare/67e4e197d8a32d6462c9bdc7af44d64ebde4fb5c...7317b54d79bd7d80b5361dc44a7966709d9a8b36
