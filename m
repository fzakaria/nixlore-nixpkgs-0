From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 15:28:05 +0000
Message-ID: <432725.rc4817429775@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc4816955411@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc4816955411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4817429775
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +          cat > conf/test.yaml <<'YAML'
> +          format: 1.0.0
> +          library_name: test
> +          library_version: 1.0.0
> +          library_path: /dev/null
> +          commands:
> +              - testcmd   : Test command
> +          YAML

done
