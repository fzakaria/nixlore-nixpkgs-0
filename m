From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Sat, 29 Nov 2025 12:16:28 +0000
Message-ID: <465533.rc2572988222@nixpkgs.nixlore.dev>
In-Reply-To: <465533.rc2572280222@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev> <465533.rc2572280222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#discussion_r2572988222
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j_4/package.nix b/pkgs/by-name/ne/neo4j_4/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +            which
> +          ]
> +        } \
> +        --set JAVA_HOME ${openjdk11}
> +    done
> +  '';
> +
> +  meta = with lib; {

It is not recommended to use with lib, and it is tracked, I'm not sure if it's documented in the manual on why it is discouraged to use : https://github.com/NixOS/nixpkgs/issues/208242 @42LoCo42 

Ref link to why should be avoided is : https://nix.dev/guides/best-practices#with-scopes
