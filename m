From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrs: init at 0.10.4
Date: Tue, 26 Aug 2025 04:38:06 +0000
Message-ID: <436843.rc2299736269@nixpkgs.nixlore.dev>
In-Reply-To: <436843.patch.8ebb80c2bb39@nixpkgs.nixlore.dev>
References: <436843@nixpkgs.nixlore.dev> <436843.patch.8ebb80c2bb39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436843#discussion_r2299736269
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocrs/package.nix b/pkgs/by-name/oc/ocrs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ocrs";
> +  version = "0.10.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "robertknight";
> +    repo = pname;
> +    tag = "${pname}-v${version}";

```suggestion
    repo = "ocrs";
    tag = "ocrs-v${finalAttrs.version}";
```
