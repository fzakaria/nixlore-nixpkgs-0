From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Mon, 08 Dec 2025 04:02:44 +0000
Message-ID: <468179.rc2596964374@nixpkgs.nixlore.dev>
In-Reply-To: <468179.patch.02b6c956b456@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev> <468179.patch.02b6c956b456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#discussion_r2596964374
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  version = "8.50.0";
> +
> +  # DOCS https://gitlab.com/gitlab-org/editor-extensions/gitlab-lsp#node-version
> +  nodejs = nodejs_22;
> +
> +  src = fetchFromGitLab {
> +    owner = "gitlab-org";
> +    repo = "editor-extensions/gitlab-lsp";

```suggestion
    domain = "gitlab-org";
    owner = "editor-extensions";
    repo = "gitlab-lsp";
```
