From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Mon, 11 Aug 2025 14:49:13 +0000
Message-ID: <432579.rc2267022541@nixpkgs.nixlore.dev>
In-Reply-To: <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev> <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#discussion_r2267022541
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +    patchShebangs $out/bin
> +
> +    runHook postFixup
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/tarickb/sasl-xoauth2";

```suggestion
    homepage = "https://github.com/tarickb/sasl-xoauth2";
    changelog = "https://github.com/tarickb/sasl-xoauth2/blob/${finalAttrs.src.tag}/ChangeLog";
```
