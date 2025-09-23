From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Tue, 23 Sep 2025 01:43:51 +0000
Message-ID: <443639.rc2370795392@nixpkgs.nixlore.dev>
In-Reply-To: <443639.patch.639cede29296@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev> <443639.patch.639cede29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#discussion_r2370795392
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nodejs = nodejs_24;
> +  npmDepsHash = "sha256-T70Oxn97oDyFSxkJ55nlM2ET0UEWpo8ahnipkUwgTcM=";
> +  makeCacheWritable = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "edrlab";
> +    repo = "thorium-reader";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
