From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.otel: init at 0.1.2
Date: Wed, 09 Sep 2026 12:06:48 +0000
Message-ID: <561242.rc3968126970@nixpkgs.nixlore.dev>
In-Reply-To: <561242.rc3968029006@nixpkgs.nixlore.dev>
References: <561242@nixpkgs.nixlore.dev> <561242.rc3968029006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561242#discussion_r3968126970
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules/otel/package.nix b/pkgs/servers/http/nginx/modules/otel/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +let
> +  # Same revision opentelemetry-cpp builds against.
> +  opentelemetry-proto = fetchFromGitHub {
> +    owner = "open-telemetry";
> +    repo = "opentelemetry-proto";
> +    rev = "v1.10.0";
> +    hash = "sha256-RJrS0C4GZfUdETff+ZlbJr67Z+JObrLsDvyGqobf4UI=";
> +  };

Yes, I wanted to do that, just thought of doing it in a different PR.
