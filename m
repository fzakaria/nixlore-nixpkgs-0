From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] donetick: init at 0.1.76
Date: Tue, 25 Aug 2026 23:41:15 +0000
Message-ID: <551607.rc3858446967@nixpkgs.nixlore.dev>
In-Reply-To: <551607.patch.7053342ca42e@nixpkgs.nixlore.dev>
References: <551607@nixpkgs.nixlore.dev> <551607.patch.7053342ca42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551607#discussion_r3858446967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/donetick/frontend.nix b/pkgs/by-name/do/donetick/frontend.nix
> @@ -0,0 +1,56 @@
> [...]
> +  # According to [1], "the frontend's own v1.2.x tags aren't what
> +  # a backend release actually consumes.". Instead it is suggested to
> +  # "pick the frontend main commit that was HEAD around your backend
> +  # tag's build time", which is also what the CI does[2]. So we're
> +  # replicating that behavior inside ./update.sh
> +  # [1] https://github.com/donetick/donetick/discussions/787
> +  # [2] https://github.com/donetick/donetick/blob/06f06f70b3114bcd03fdd7662fac6740f92c3fcf/.github/workflows/go-release.yml#L30
> +  version = "unstable-2026-07-25";

```suggestion
  version = "0-unstable-2026-07-25";
```
