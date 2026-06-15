From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evilginx2: init at 3.3.0
Date: Mon, 15 Jun 2026 07:53:08 +0000
Message-ID: <531851.rc3411818450@nixpkgs.nixlore.dev>
In-Reply-To: <531851.patch.a3b48b5c0c78@nixpkgs.nixlore.dev>
References: <531851@nixpkgs.nixlore.dev> <531851.patch.a3b48b5c0c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531851#discussion_r3411818450
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evilginx2/package.nix b/pkgs/by-name/ev/evilginx2/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    makeWrapper $out/bin/evilginx2-raw $out/bin/evilginx2 \
> +      --add-flags "-p $out/share/evilginx2/phishlets"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Standalone man-in-the-middle attack framework";
> +    homepage = "https://github.com/kgretzky/evilginx2";
> +    license = licenses.bsd3; # Updated to correct license matching upstream v3

```suggestion
    license = lib.licenses.bsd3; # Updated to correct license matching upstream v3
```
