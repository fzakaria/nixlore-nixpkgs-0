From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 18:30:00 +0000
Message-ID: <530947.rc3405471792@nixpkgs.nixlore.dev>
In-Reply-To: <530947.patch.b36cb1bb91ac@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.patch.b36cb1bb91ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3405471792
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,122 +1,178 @@
> [...]
> +      "package-lock.json"
> +      "go.mod"
> +      "go.sum"
> +      ".gitattributes"
> +      ".gitignore"
> +      ".gitmodules"
> +      ".hgignore"
> +      ".svnignore"

```suggestion
```

as-per https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3401350657
