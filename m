From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatus-cli: init at 1.0.0
Date: Wed, 26 Nov 2025 13:49:01 +0000
Message-ID: <465193.rc2565084718@nixpkgs.nixlore.dev>
In-Reply-To: <465193.patch.f24c50f608ca@nixpkgs.nixlore.dev>
References: <465193@nixpkgs.nixlore.dev> <465193.patch.f24c50f608ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465193#discussion_r2565084718
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gatus-cli/package.nix b/pkgs/by-name/ga/gatus-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "gatus-cli";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "TwiN";
> +    repo = "gatus-cli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
