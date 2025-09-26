From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: init at 2.1.0
Date: Fri, 26 Sep 2025 12:46:20 +0000
Message-ID: <446268.rc2382318038@nixpkgs.nixlore.dev>
In-Reply-To: <446268.rc2382024761@nixpkgs.nixlore.dev>
References: <446268@nixpkgs.nixlore.dev> <446268.rc2382024761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446268#discussion_r2382318038
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgsql-tools/update.sh b/pkgs/by-name/pg/pgsql-tools/update.sh
> @@ -0,0 +1,40 @@
> [...]
> +    echo "sha256-$(nix hash convert --to base64 "sha256:$base32")"
> +}
> +
> +FILE="${1:-package.nix}"
> +
> +sed -i "s|version = \".*\"|version = \"$VERSION\"|" "$FILE"
> +
> +hash=$(get_hash "https://github.com/microsoft/pgsql-tools/releases/download/v${VERSION}/pgsqltoolsservice-linux-x64.tar.gz")

Hi,

Thank you im go to look on it.

Best Regards
