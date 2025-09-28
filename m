From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yatto: init at 0.18.1
Date: Sun, 28 Sep 2025 23:36:10 +0000
Message-ID: <447026.rc2386421456@nixpkgs.nixlore.dev>
In-Reply-To: <447026.patch.a1f5841e583d@nixpkgs.nixlore.dev>
References: <447026@nixpkgs.nixlore.dev> <447026.patch.a1f5841e583d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447026#discussion_r2386421456
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yatto/package.nix b/pkgs/by-name/ya/yatto/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "yatto";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "handlebargh";
> +    repo = "yatto";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
(with `finalAttrs`)
```suggestion
    tag = "v${finalAttrs.version}";
```
