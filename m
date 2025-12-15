From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Mon, 15 Dec 2025 12:07:51 +0000
Message-ID: <468179.rc2619141712@nixpkgs.nixlore.dev>
In-Reply-To: <468179.patch.02b6c956b456@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev> <468179.patch.02b6c956b456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#discussion_r2619141712
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  nodejs = nodejs_22;
> +
> +  src = fetchFromGitLab {
> +    group = "gitlab-org";
> +    owner = "editor-extensions";
> +    repo = "gitlab-lsp";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-K5SXpmmq1l+StW13np5eAenVBdtRa5xVpXqSILojPrk=";

```suggestion
    hash = "sha256-K5SXpmmq1l+StW13np5eAenVBdtRa5xVpXqSILojPrk=";
```
