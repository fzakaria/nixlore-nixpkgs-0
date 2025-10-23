From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ruby_{3_1,3_2}: drop
Date: Thu, 23 Oct 2025 00:08:31 +0000
Message-ID: <451385.rc2453615361@nixpkgs.nixlore.dev>
In-Reply-To: <451385.patch.19815692fc83@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev> <451385.patch.19815692fc83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385#discussion_r2453615361
X-GitHub-Login: lilyball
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

Where did this list come from? Everything up to `CVE-2024-22667` is about Vim 9.0.x versions, and MacVim r179 is Vim 9.1. The ones starting with `CVE-2024-41957` are presumably valid, since that one is about Vim 9.1.x.
