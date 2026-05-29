From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budslink: init at 0.1.5
Date: Fri, 29 May 2026 20:38:04 +0000
Message-ID: <523393.rc3326802732@nixpkgs.nixlore.dev>
In-Reply-To: <523393.patch.014b8de912cb@nixpkgs.nixlore.dev>
References: <523393@nixpkgs.nixlore.dev> <523393.patch.014b8de912cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523393#discussion_r3326802732
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "budslink";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "maniacx";
> +    repo = "BudsLink";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
