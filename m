From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Tue, 09 Jun 2026 21:17:51 +0000
Message-ID: <525650.rc3383910663@nixpkgs.nixlore.dev>
In-Reply-To: <525650.patch.cc1c0d218984@nixpkgs.nixlore.dev>
References: <525650@nixpkgs.nixlore.dev> <525650.patch.cc1c0d218984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650#discussion_r3383910663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  postInstall = ''
> +    mv "$out/bin/minio" "$out/bin/silo"
> +  '';
> +
> +  meta = {
> +    description = "Community-maintained fork of MinIO packaged as silo";
> +    homepage = "https://github.com/pgsty/minio";
> +    changelog = "https://github.com/pgsty/minio/releases/tag/RELEASE.${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/pgsty/minio/releases/tag/${finalAttrs.src.tag}";
```
