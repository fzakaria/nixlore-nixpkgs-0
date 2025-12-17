From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Wed, 17 Dec 2025 15:02:52 +0000
Message-ID: <465521.rc2627421197@nixpkgs.nixlore.dev>
In-Reply-To: <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.patch.0c5164d8f4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r2627421197
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +buildGoModule rec {
> +  pname = "gwq";
> +  version = "0.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "d-kuro";
> +    repo = "gwq";
> +    rev = "v${version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
