From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zscaler-cacert: init at 2025-02-02
Date: Tue, 23 Dec 2025 14:59:24 +0000
Message-ID: <468122.rc2643479694@nixpkgs.nixlore.dev>
In-Reply-To: <468122.patch.b976ef503f34@nixpkgs.nixlore.dev>
References: <468122@nixpkgs.nixlore.dev> <468122.patch.b976ef503f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468122#discussion_r2643479694
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zscaler-cacert/package.nix b/pkgs/by-name/zs/zscaler-cacert/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    install -Dm644 $src $out/etc/ssl/certs/zscaler-ca.crt
> +  '';
> +
> +  meta = {
> +    description = "ZScaler Root CA certificate";
> +    homepage = "https://keyserver.dhl.com/certificates";
> +    license = lib.licenses.cc0;

The CC0 Public Domain Dedication is not equivalent to something being in the public domain, as it contains additional fallback grants not present here.

I agree this is in the public domain in any country I'm aware of.

```suggestion
    license = lib.licenses.publicDomain;
```
