From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtp-mount: init at 0.5.0
Date: Sun, 27 Sep 2026 15:34:14 +0000
Message-ID: <566277.rc4115923927@nixpkgs.nixlore.dev>
In-Reply-To: <566277.patch.4be71bc08e07@nixpkgs.nixlore.dev>
References: <566277@nixpkgs.nixlore.dev> <566277.patch.4be71bc08e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566277#discussion_r4115923927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtp-mount/package.nix b/pkgs/by-name/mt/mtp-mount/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "mtp-mount";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "vdavid";
> +    repo = "mtp-mount";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
