From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygpoabuse: init at 0-unstable-2025-11-09
Date: Sun, 09 Nov 2025 22:14:57 +0000
Message-ID: <460088.rc2508358097@nixpkgs.nixlore.dev>
In-Reply-To: <460088.patch.179c5fff05ae@nixpkgs.nixlore.dev>
References: <460088@nixpkgs.nixlore.dev> <460088.patch.179c5fff05ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460088#discussion_r2508358097
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pygpoabuse/package.nix b/pkgs/by-name/py/pygpoabuse/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "pygpoabuse";
> +  version = "unstable-2025-11-09";

```suggestion
  version = "0-unstable-2025-11-09";
```

see https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
