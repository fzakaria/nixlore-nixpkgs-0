From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cogfly: init at 1.2.5
Date: Sat, 03 Oct 2026 16:16:01 +0000
Message-ID: <560694.rc4173886241@nixpkgs.nixlore.dev>
In-Reply-To: <560694.patch.e31a2340212e@nixpkgs.nixlore.dev>
References: <560694@nixpkgs.nixlore.dev> <560694.patch.e31a2340212e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560694#discussion_r4173886241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with pkgs; [
> +    gradle_9
> +    makeWrapper
> +  ];
> +
> +  buildInputs = with pkgs; [

```suggestion
  nativeBuildInputs = [
    gradle_9
    makeWrapper
  ];

  buildInputs = [
```
