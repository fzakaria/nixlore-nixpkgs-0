From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaiiu-immich-proxy: init at 0.1.0 and module
Date: Wed, 04 Feb 2026 00:30:03 +0000
Message-ID: <485983.rc2761628534@nixpkgs.nixlore.dev>
In-Reply-To: <485983.patch.1d55f361fc21@nixpkgs.nixlore.dev>
References: <485983@nixpkgs.nixlore.dev> <485983.patch.1d55f361fc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485983#discussion_r2761628534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix b/pkgs/by-name/ya/yaiiu-immich-proxy/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  postFixup = ''
> +    mv $out/bin/immich-proxy $out/bin/yaiiu-immixh-proxy
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/FawenYo/YAIIU/tree/main/immich-proxy";
> +    description = "A proxy server that sits between iOS background upload extension and Immich server. It handles the conversion of raw photo data to the multipart/form-data format required by Immich API.";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.agpl3Only;
```
Why `Plus`?
