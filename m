From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Tue, 09 Dec 2025 10:26:45 +0000
Message-ID: <468179.rc2602014132@nixpkgs.nixlore.dev>
In-Reply-To: <468179.rc2596964374@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev> <468179.rc2596964374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#discussion_r2602014132
X-GitHub-Login: yajo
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

IIUC correctly, domain should refer to `gitlab.com`, so it's OK as it is.
