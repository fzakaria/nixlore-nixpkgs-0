From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ruby_{3_1,3_2}: drop
Date: Thu, 23 Oct 2025 00:29:29 +0000
Message-ID: <451385.rc2453636525@nixpkgs.nixlore.dev>
In-Reply-To: <451385.rc2453615361@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev> <451385.rc2453615361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385#discussion_r2453636525
X-GitHub-Login: emilazy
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

It’s from https://nvd.nist.gov/vuln/search#/nvd/home?cpeFilterMode=cpe&cpeName=cpe:2.3:a:vim:vim:9.0.1897:*:*:*:*:*:*:*&resultType=records; I think I mixed up the base Vim version with the previous one. The correct list is presumably https://nvd.nist.gov/vuln/search#/nvd/home?cpeFilterMode=cpe&cpeName=cpe:2.3:a:vim:vim:9.1.0000:*:*:*:*:*:*:*&resultType=records, which matches CVE-2024-41957 as the starting point. Sorry about that. Fix is https://github.com/NixOS/nixpkgs/pull/454720.
