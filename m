From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fingwit: init at 1.1.0
Date: Mon, 08 Jun 2026 19:26:55 +0000
Message-ID: <529539.rc3375810403@nixpkgs.nixlore.dev>
In-Reply-To: <529539.patch.0a61d0d53a60@nixpkgs.nixlore.dev>
References: <529539@nixpkgs.nixlore.dev> <529539.patch.0a61d0d53a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529539#discussion_r3375810403
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fingwit/package.nix b/pkgs/by-name/fi/fingwit/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    substituteInPlace $out/bin/fingwit \
> +      --replace-fail "xsi-fingerprint-symbolic" "auth-fingerprint-symbolic"
> +  '';
> +
> +  meta = {
> +    description = "Fingerprint configuration tool (XApp)";
> +    homepage = "https://github.com/xapp-project/fingwit";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.gpl3;
```
See https://github.com/xapp-project/fingwit#license and  https://github.com/xapp-project/fingwit/blob/master/LICENSE
