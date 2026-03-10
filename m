From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 10 Mar 2026 02:42:04 +0000
Message-ID: <498415.rc2908982357@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r2908982357
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "shinestacker";
> +  version = "1.14.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "lucalista";
> +    repo = "shinestacker";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
