From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Wed, 27 Aug 2025 11:53:40 +0000
Message-ID: <436160.rc2303702606@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2301641084@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2301641084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2303702606
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      "''${gappsWrapperArgs[@]}"
> +  '';
> +
> +  meta = {
> +    description = "Python library for interacting with NetworkManager CLI";
> +    homepage = "https://github.com/s-adi-dev/nmgui";
> +    license = lib.licenses.mit;

FIxed!
