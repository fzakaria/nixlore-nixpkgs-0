From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscgoesbrrr: init at 1.42.0
Date: Mon, 29 Sep 2025 03:39:04 +0000
Message-ID: <447061.rc2386605639@nixpkgs.nixlore.dev>
In-Reply-To: <447061.patch.c0dc8b495e5d@nixpkgs.nixlore.dev>
References: <447061@nixpkgs.nixlore.dev> <447061.patch.c0dc8b495e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447061#discussion_r2386605639
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +in
> +buildNpmPackage {
> +  pname = "oscgoesbrrr";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "OscToys";
> +    repo = "OscGoesBrrr";
> +    rev = "a3f951756bdeefcc690b98d4c4f22c2230464be7";

```suggestion
    tag = "release/${version}";
```
