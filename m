From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Wed, 27 Aug 2025 13:04:57 +0000
Message-ID: <436160.rc2303873242@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296562653@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296562653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2303873242
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +        };
> +
> +        pyproject = true;
> +
> +        postPatch = ''
> +          substituteInPlace nmcli/_system.py \
> +            --replace-fail "['nmcli']" "['${networkmanager}/bin/nmcli']" \
> +            --replace-fail "'nmcli']" "'${networkmanager}/bin/nmcli']"

With the patch this is done 👍🏻
