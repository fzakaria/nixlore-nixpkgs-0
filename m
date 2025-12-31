From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Wed, 31 Dec 2025 10:13:21 +0000
Message-ID: <473776.rc2655146238@nixpkgs.nixlore.dev>
In-Reply-To: <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2655146238
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "audiosource";
> +  version = "1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "gdzx";
> +    repo = "audiosource";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
