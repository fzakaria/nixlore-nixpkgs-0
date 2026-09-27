From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtp-mount: init at 0.5.0
Date: Sun, 27 Sep 2026 15:34:27 +0000
Message-ID: <566277.rc4115924580@nixpkgs.nixlore.dev>
In-Reply-To: <566277.patch.4be71bc08e07@nixpkgs.nixlore.dev>
References: <566277@nixpkgs.nixlore.dev> <566277.patch.4be71bc08e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566277#discussion_r4115924580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtp-mount/package.nix b/pkgs/by-name/mt/mtp-mount/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Mount MTP devices as local filesystems via FUSE";
> +    homepage = "https://github.com/vdavid/mtp-mount";
> +    changelog = "https://github.com/vdavid/mtp-mount/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/vdavid/mtp-mount/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
