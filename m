From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-scheduler-hook: init at 0.4.0
Date: Mon, 15 Dec 2025 20:43:14 +0000
Message-ID: <471136.rc2620788911@nixpkgs.nixlore.dev>
In-Reply-To: <471136.patch.f3f77f13de9b@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev> <471136.patch.f3f77f13de9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136#discussion_r2620788911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "nix-scheduler-hook";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lisanna-dettwyler";
> +    repo = pname;
> +    tag = "v" + version;

```suggestion
    tag = "v${version}";
```
