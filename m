From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 02:39:46 +0000
Message-ID: <448561.rc2423295064@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423295064
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi/base.nix b/pkgs/by-name/in/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +  stdenv,
> +}:
> +intel-oneapi.mkIntelOneApi rec {
> +  pname = "intel-oneapi-base-toolkit";
> +
> +  src = fetchurl {
> +    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/3b7a16b3-a7b0-460f-be16-de0d64fa6b1e/intel-oneapi-base-toolkit-2025.2.1.44_offline.sh";
> +    sha256 = "0fg4mcp6syhmp2fhariv3raxlikakvm557w7ppc9vfdsj4ji2md1";

> [!NOTE]
> This is a non-blocking review comment.

Prefer `hash` to `sha256`
