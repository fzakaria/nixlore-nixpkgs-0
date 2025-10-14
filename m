From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsbrowser2: init at 2.0.10
Date: Tue, 14 Oct 2025 12:50:37 +0000
Message-ID: <450632.rc2429047810@nixpkgs.nixlore.dev>
In-Reply-To: <450632.rc2428915341@nixpkgs.nixlore.dev>
References: <450632@nixpkgs.nixlore.dev> <450632.rc2428915341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450632#discussion_r2429047810
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,66 +1,66 @@
> [...]
>    List of active NixOS maintainers.
> -   ```nix
> -   handle = {
> -     # Required
> -     name = "Your name";
> -     github = "GithubUsername";
> -     githubId = your-github-id;
> +  ```nix

That's the output of running `nix fmt`. Should I not do that for this commit?
