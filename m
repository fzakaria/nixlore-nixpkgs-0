From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aperture-cli: init at 0.0.8
Date: Sun, 19 Jul 2026 22:48:12 +0000
Message-ID: <543268.rc3611499420@nixpkgs.nixlore.dev>
In-Reply-To: <543268.patch.05369419249f@nixpkgs.nixlore.dev>
References: <543268@nixpkgs.nixlore.dev> <543268.patch.05369419249f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543268#discussion_r3611499420
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aperture-cli/package.nix b/pkgs/by-name/ap/aperture-cli/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-s+slAWcv6IJtfCJK8wORGsl7X0KoVXnxajYSD/AvbcI=";
> +  };
> +
> +  vendorHash = "sha256-LXkf5l52+7JflU39MY4aNwiLa9rYaB4G1mPTRhm+l/8=";
> +
> +  meta = {
> +    homepage = "https://github.com/tailscale/aperture-cli";

```suggestion
    homepage = "https://github.com/tailscale/aperture-cli";
    changelog = "https://github.com/tailscale/aperture-cli/releases/tag/${finalAttrs.src.tag}"
```
