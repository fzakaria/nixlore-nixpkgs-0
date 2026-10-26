From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.canvasapi: init at 3.6.0
Date: Mon, 26 Oct 2026 05:45:02 +0000
Message-ID: <578802.rc4374286575@nixpkgs.nixlore.dev>
In-Reply-To: <578802@nixpkgs.nixlore.dev>
References: <578802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578802#discussion_r4374286575
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canvasapi/default.nix b/pkgs/development/python-modules/canvasapi/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "canvasapi";
> +  version = "3.6.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ucfopen";
> +    repo = "canvasapi";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
