From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] raind: init at 0.2.0
Date: Fri, 28 Aug 2026 13:11:38 +0000
Message-ID: <557274.rc3880847300@nixpkgs.nixlore.dev>
In-Reply-To: <557274.patch.368a0d2e91b6@nixpkgs.nixlore.dev>
References: <557274@nixpkgs.nixlore.dev> <557274.patch.368a0d2e91b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557274#discussion_r3880847300
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raind/package.nix b/pkgs/by-name/ra/raind/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "raind";
> +  version = "0.2.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "rokuroo171";
> +    repo = "raind";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
Since we're pulling a tag anyway, we might as well use the attribute.
