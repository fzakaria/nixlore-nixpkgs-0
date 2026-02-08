From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Sun, 08 Feb 2026 21:04:18 +0000
Message-ID: <427694.rc2779847552@nixpkgs.nixlore.dev>
In-Reply-To: <427694.patch.54ad89498af7@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev> <427694.patch.54ad89498af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#discussion_r2779847552
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -105,6 +113,45 @@ in
>            docker.enable = true;
>          };
>        };
> +
> +    dockerBuild =

```suggestion
    # Host with relaxed sandbox for signature inclusion into build (impure)
    dockerBuild =
```
