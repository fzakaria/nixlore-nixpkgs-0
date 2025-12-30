From: "PedroManse" <PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: recommend using the script from master
Date: Tue, 30 Dec 2025 13:10:53 +0000
Message-ID: <475272.rc2652982935@nixpkgs.nixlore.dev>
In-Reply-To: <475272.patch.bb3cbeeecdc8@nixpkgs.nixlore.dev>
References: <475272@nixpkgs.nixlore.dev> <475272.patch.bb3cbeeecdc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475272#discussion_r2652982935
X-GitHub-Login: PedroManse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -177,19 +192,19 @@ Finally, there are some plugins that are also packaged in nodePackages because t
>  Run the update script with a GitHub API token that has at least `public_repo` access. Running the script without the token is likely to result in rate-limiting (429 errors). For steps on creating an API token, please refer to [GitHub's token documentation](https://docs.github.com/en/free-pro-team@latest/github/authenticating-to-github/creating-a-personal-access-token).
>  
>  ```sh
> -nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --github-token=mytoken' # or set GITHUB_TOKEN environment variable
> +vim-plugins-updater --github-token=mytoken # or set GITHUB_TOKEN environment variable

```suggestion
vim-plugins-updater --github-token mytoken # or set GITHUB_TOKEN environment variable
```
