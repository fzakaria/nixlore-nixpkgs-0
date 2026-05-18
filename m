From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustang-cli: init at 2.23.1
Date: Mon, 18 May 2026 16:26:03 +0000
Message-ID: <518374.rc3260461600@nixpkgs.nixlore.dev>
In-Reply-To: <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev> <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374#discussion_r3260461600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +maven.buildMavenPackage {
> +  inherit version;
> +  pname = "mustang-cli";
> +
> +  src = fetchFromGitHub {
> +    owner = "ZUGFeRD";
> +    repo = "mustangproject";
> +    rev = "core-${version}";

```suggestion
    tag = "core-${version}";
```
