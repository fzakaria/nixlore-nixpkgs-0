From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-email: init at 5.5.2
Date: Sun, 23 Nov 2025 04:28:46 +0000
Message-ID: <457641.rc2553766492@nixpkgs.nixlore.dev>
In-Reply-To: <457641.patch.c541710bb2c7@nixpkgs.nixlore.dev>
References: <457641@nixpkgs.nixlore.dev> <457641.patch.c541710bb2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457641#discussion_r2553766492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +}:
> +
> +let
> +  script = "git-credential-outlook";
> +in
> +callPackage ../package.nix {
> +  pname = script;
> +  scripts = [ script ];

```suggestion
callPackage ../package.nix {
  pname = "git-credential-outlook";
  scripts = [ "git-credential-outlook" ];
```
