From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl2-ssh-agent: init at 0.9.6
Date: Sun, 23 Nov 2025 03:19:48 +0000
Message-ID: <444409.rc2553728788@nixpkgs.nixlore.dev>
In-Reply-To: <444409.patch.db30e414690c@nixpkgs.nixlore.dev>
References: <444409@nixpkgs.nixlore.dev> <444409.patch.db30e414690c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444409#discussion_r2553728788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsl2-ssh-agent/package.nix b/pkgs/by-name/ws/wsl2-ssh-agent/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "wsl2-ssh-agent";
> +  version = "0.9.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "mame";
> +    repo = pname;

```suggestion
    repo = "wsl2-ssh-agent";
```
