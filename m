From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 18:48:04 +0000
Message-ID: <465533.rc2572306261@nixpkgs.nixlore.dev>
In-Reply-To: <465533.rc2572287376@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev> <465533.rc2572287376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#discussion_r2572306261
X-GitHub-Login: 42LoCo42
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

While I do still need to learn how to properly use `updateScript`, it's pretty unlikely that this specific edition of Neo4j would still receive updates - 4.x is basically dead and we sadly only need it for BloodHound-CE.
