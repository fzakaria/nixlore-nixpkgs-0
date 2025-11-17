From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 17 Nov 2025 14:27:56 +0000
Message-ID: <459790.rc2534296257@nixpkgs.nixlore.dev>
In-Reply-To: <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev> <459790.patch.b4e2cfb57cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#discussion_r2534296257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/mobile/plasma-phonebook.nix b/pkgs/kde/mobile/plasma-phonebook.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "plasma-phonebook";
> +  version = "24.02.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "plasma-mobile";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "plasma-phonebook";
```
that is bad style we agreed to stop doing
