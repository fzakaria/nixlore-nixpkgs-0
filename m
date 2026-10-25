From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cfait: init at 1.2.0
Date: Sun, 25 Oct 2026 11:21:43 +0000
Message-ID: <575223.rc4370648823@nixpkgs.nixlore.dev>
In-Reply-To: <575223.patch.a067232781dd@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev> <575223.patch.a067232781dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223#discussion_r4370648823
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ openssl ];
> +
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +  meta = {
> +    description = "Fast, offline-first CalDAV and local task manager";
> +    homepage = "https://git.disroot.org/trougnouf/cfait";

```suggestion
    homepage = "https://git.disroot.org/trougnouf/cfait";
    changelog = "https://git.disroot.org/trougnouf/cfait/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
```
