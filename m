From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fingwit: init at 1.1.0
Date: Tue, 09 Jun 2026 05:43:52 +0000
Message-ID: <529539.rc3378181716@nixpkgs.nixlore.dev>
In-Reply-To: <529539.rc3375800043@nixpkgs.nixlore.dev>
References: <529539@nixpkgs.nixlore.dev> <529539.rc3375800043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529539#discussion_r3378181716
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fingwit/package.nix b/pkgs/by-name/fi/fingwit/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      --replace-fail "xsi-fingerprint-symbolic" "auth-fingerprint-symbolic"
> +  '';
> +
> +  meta = {
> +    description = "Fingerprint configuration tool (XApp)";
> +    homepage = "https://github.com/xapp-project/fingwit";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;

Done - added myself as maintainer to `maintainer-list` as well as this package.
