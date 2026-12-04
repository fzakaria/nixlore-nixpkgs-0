From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ompl: init at 2.0.2
Date: Fri, 04 Dec 2026 16:37:47 +0000
Message-ID: <595972.rc4802722837@nixpkgs.nixlore.dev>
In-Reply-To: <595972.patch.3b14f684019b@nixpkgs.nixlore.dev>
References: <595972@nixpkgs.nixlore.dev> <595972.patch.3b14f684019b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595972#discussion_r4802722837
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/ompl/package.nix b/pkgs/by-name/om/ompl/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ompl";
> +    repo = "ompl";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
Turbo-nit
