From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ruby_{3_1,3_2}: drop
Date: Thu, 23 Oct 2025 16:11:11 +0000
Message-ID: <451385.rc2455825577@nixpkgs.nixlore.dev>
In-Reply-To: <451385.rc2453615361@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev> <451385.rc2453615361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385#discussion_r2455825577
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -217,5 +217,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "CVE-2024-47814"
> +      "CVE-2025-1215"
> +      "CVE-2025-22134"
> +      "CVE-2025-24014"
> +      "CVE-2025-26603"
> +      "CVE-2025-29768"
> +      "CVE-2025-53905"
> +      "CVE-2025-53906"

CPE are always a pleasure to work with :weary:
