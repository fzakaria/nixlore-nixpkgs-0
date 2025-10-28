From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Tue, 28 Oct 2025 12:58:24 +0000
Message-ID: <453532.rc2469485615@nixpkgs.nixlore.dev>
In-Reply-To: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2469485615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/ltspice.sh b/pkgs/by-name/lt/ltspice/ltspice.sh
> @@ -0,0 +1,21 @@
> [...]
> +
> +# Original Authors: fenugrec <fenugrec users sourceforge net> and Max Stabel <max dot stabel03 at gmail dot com>
> +
> +CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/ltspice"
> +
> +if [ ! -d $CONFIG_DIR ]; then
> +   mkdir -p $CONFIG_DIR
> +fi

```suggestion
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/ltspice"

if [[ ! -d $CONFIG_DIR ]]; then
   mkdir -p "$CONFIG_DIR"
fi
```
