From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sun, 24 Aug 2025 09:18:11 +0000
Message-ID: <432035.rc2296582946@nixpkgs.nixlore.dev>
In-Reply-To: <432035.rc2280959635@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.rc2280959635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2296582946
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-cli/update.sh b/pkgs/by-name/cu/cursor-cli/update.sh
> @@ -0,0 +1,22 @@
> [...]
> +# Check if release matches the pattern YYYY.MM.DD-{commithash}
> +if [[ "$release" =~ ^[0-9]{4}\.[0-9]{2}\.[0-9]{2}-[a-f0-9]+$ ]]; then
> +  timestamp=$(echo "$release" | cut -d"-" -f1 | tr "." "-")
> +  version="0-unstable-$timestamp"
> +else
> +  version="$release"
> +fi
> +

Thank you, I just updated the changes :)
