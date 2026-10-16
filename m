From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:26:14 +0000
Message-ID: <567569.rc4295708458@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288200268@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288200268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295708458
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/update-zod.sh b/pkgs/by-name/co/context-mode/update-zod.sh
> @@ -0,0 +1,38 @@
> [...]
> +echo "zod: checking pin against context-mode's package.json"
> +
> +PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
> +OUTPUT_FILE="$PACKAGE_DIR/package.nix"
> +
> +CM_VERSION=$(grep -m1 '^  version = "' "$OUTPUT_FILE" | sed -E 's/.*"(.*)".*/\1/')
> +ZOD_RANGE=$(
> +  curl --silent --fail --location \

Done
