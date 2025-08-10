From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empire-compiler: init at 0.3.3
Date: Sun, 10 Aug 2025 05:31:26 +0000
Message-ID: <432397.rc2265121562@nixpkgs.nixlore.dev>
In-Reply-To: <432397.patch.5978a51e11d1@nixpkgs.nixlore.dev>
References: <432397@nixpkgs.nixlore.dev> <432397.patch.5978a51e11d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432397#discussion_r2265121562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "empire-compiler";
> +  version = "0.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "bc-security";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
for a tag use tag
