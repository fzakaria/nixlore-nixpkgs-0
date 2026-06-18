From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 18 Jun 2026 11:27:55 +0000
Message-ID: <527821.rc3435398443@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435398443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine/2.nix b/pkgs/by-name/io/iocaine/2.nix
> @@ -0,0 +1,18 @@
> [...]
> +callPackage ./generic.nix {
> +  version = "2.5.1";
> +
> +  src = fetchFromGitea {
> +    domain = "git.madhouse-project.org";
> +    owner = "iocaine";
> +    repo = "iocaine";
> +    tag = "iocaine-2.5.1";

```suggestion
    tag = "iocaine-${version}";
```
