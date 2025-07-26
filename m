From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] venator: init at 1.0.4
Date: Sat, 26 Jul 2025 05:53:32 +0000
Message-ID: <428403.rc2232589149@nixpkgs.nixlore.dev>
In-Reply-To: <428403.patch.d734dad0af7c@nixpkgs.nixlore.dev>
References: <428403@nixpkgs.nixlore.dev> <428403.patch.d734dad0af7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428403#discussion_r2232589149
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/venator/package.nix b/pkgs/by-name/ve/venator/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "venator";
> +  version = "1.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "kmdreko";
> +    repo = "venator";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
