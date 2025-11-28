From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 18:53:40 +0000
Message-ID: <465533.rc2572312659@nixpkgs.nixlore.dev>
In-Reply-To: <465533.rc2572278413@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev> <465533.rc2572278413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#discussion_r2572312659
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j_4/package.nix b/pkgs/by-name/ne/neo4j_4/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +        --set JAVA_HOME ${openjdk11}
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Highly scalable, robust (fully ACID) native graph database";
> +    homepage = "https://neo4j.com";
> +    changelog = "https://neo4j.com/release-notes/database/neo4j-4.4.46";

Done!
