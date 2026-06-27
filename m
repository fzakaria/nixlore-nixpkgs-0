From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.rocqnavi: init at 0.5.0
Date: Sat, 27 Jun 2026 07:56:27 +0000
Message-ID: <535921.rc3485624829@nixpkgs.nixlore.dev>
In-Reply-To: <535921.patch.cbe7fae92176@nixpkgs.nixlore.dev>
References: <535921@nixpkgs.nixlore.dev> <535921.patch.cbe7fae92176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535921#discussion_r3485624829
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqnavi/default.nix b/pkgs/development/rocq-modules/rocqnavi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      case = case: out: { inherit case out; };
> +    in
> +    with versions;
> +    switch rocq-core.rocq-version [
> +      (case (range "9.0" "9.2") "0.5.0")
> +    ] null;
> +  release = {
> +    "0.5.0".sha256 = "sha256-pmK4gD5ccerjr2UVgwGIVbjH/RiXdYQq79/XFetiHZg=";

```suggestion
    "0.5.0".hash = "sha256-pmK4gD5ccerjr2UVgwGIVbjH/RiXdYQq79/XFetiHZg=";
```
