From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus: init at 4.3.3
Date: Thu, 10 Sep 2026 23:05:28 +0000
Message-ID: <558174.rc3984266870@nixpkgs.nixlore.dev>
In-Reply-To: <558174.patch.69c87ff645e9@nixpkgs.nixlore.dev>
References: <558174@nixpkgs.nixlore.dev> <558174.patch.69c87ff645e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558174#discussion_r3984266870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminus/package.nix b/pkgs/by-name/te/terminus/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  strictDeps = true;
> +  pname = "terminus";
> +  version = "4.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "pantheon-systems";
> +    repo = "terminus";
> +    tag = "4.3.3";

```suggestion
    tag = version;
```
