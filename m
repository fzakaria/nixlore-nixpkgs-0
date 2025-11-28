From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 18:31:06 +0000
Message-ID: <465533.rc2572287376@nixpkgs.nixlore.dev>
In-Reply-To: <465533.patch.f8c1763f4541@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev> <465533.patch.f8c1763f4541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#discussion_r2572287376
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j_4/package.nix b/pkgs/by-name/ne/neo4j_4/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +            openjdk11
> +            which
> +          ]
> +        } \
> +        --set JAVA_HOME ${openjdk11}
> +    done
> +  '';
> +

consider addint he following here so so that you as a package maintainer are able to merge simple update PR's created by the r-ryantm Bot:
```nix
passthru.updateScript = nix-update-script { };
```
