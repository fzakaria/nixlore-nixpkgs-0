From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxai: init at 1.1.1
Date: Fri, 19 Sep 2025 16:13:41 +0000
Message-ID: <444178.rc2363490751@nixpkgs.nixlore.dev>
In-Reply-To: <444178.patch.ef4adebc71f6@nixpkgs.nixlore.dev>
References: <444178@nixpkgs.nixlore.dev> <444178.patch.ef4adebc71f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444178#discussion_r2363490751
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildGoModule rec {
> +  pname = "tmuxai";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "alvinunreal";
> +    repo = "tmuxai";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
