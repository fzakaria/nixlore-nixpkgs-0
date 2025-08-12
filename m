From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Tue, 12 Aug 2025 13:03:59 +0000
Message-ID: <431307.rc2269780266@nixpkgs.nixlore.dev>
In-Reply-To: <431307.patch.73da1baabeef@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.patch.73da1baabeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2269780266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-color-widgets/default.nix b/pkgs/development/libraries/qt-color-widgets/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "qt-color-widgets";
> +  version = "2.2.0-unstable-2025-05-26";
> +
> +  src = fetchFromGitLab {
> +    repo = "qt-color-widgets";
> +    owner = "mattbas";

```suggestion
    owner = "mattbas";
    repo = "qt-color-widgets";
```

I was first a bit confused about the repo name because those where not following the defacto standard 😅
