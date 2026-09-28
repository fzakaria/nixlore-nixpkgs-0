From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 19:30:45 +0000
Message-ID: <567985.rc4126233030@nixpkgs.nixlore.dev>
In-Reply-To: <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4126233030
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  dotnetBuildFlags = [
> +    "--property:PublishSingleFile=true"
> +    "--property:PublishTrimmed=true"
> +    "--property:OpenApiGenerateDocuments=false"
> +  ];
> +  executables = [ "sockseek" ];
> +
> +  # FIXME: Dotnet is turbobroken with IPv6 on networks without such connectivity

does this fix a problem in checkPhase?
