From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargz-snapshotter: init at 0.17.0
Date: Fri, 08 Aug 2025 17:37:14 +0000
Message-ID: <432055.rc2263655015@nixpkgs.nixlore.dev>
In-Reply-To: <432055.patch.53ffab1718a2@nixpkgs.nixlore.dev>
References: <432055@nixpkgs.nixlore.dev> <432055.patch.53ffab1718a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432055#discussion_r2263655015
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stargz-snapshotter/package.nix b/pkgs/by-name/st/stargz-snapshotter/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +buildGoModule rec {
> +  pname = "stargz-snapshotter";
> +  version = "0.17.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "containerd";
> +    repo = "stargz-snapshotter";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
for tag use tag
