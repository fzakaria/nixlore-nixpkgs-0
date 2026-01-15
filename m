From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Thu, 15 Jan 2026 11:13:13 +0000
Message-ID: <471712.rc2693972141@nixpkgs.nixlore.dev>
In-Reply-To: <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2693972141
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    owner = "librelane";
> +    repo = "librelane";
> +    rev = "b38f7d33a4fb9f5fb8b99715e9d6595c35df0d98";
> +    hash = "sha256-//gG1W6JWRJoZl1tPQmq3BwEGepXY0m4gWa/JmAvYDs=";
> +  };
> +
> +  patches = [
> +    ./fix_click_api.patch

```suggestion
    # https://github.com/librelane/librelane/pull/844
    (fetchpatch {
      name = "fix-click-comatibility";
      url = "https://github.com/librelane/librelane/pull/844/changes/5b63efc87b42dfaa131544f1f3d5f220118891a2.patch";
      hash = "...";
    })
```
