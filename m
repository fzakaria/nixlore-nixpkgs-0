From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.oracle.oracle-java: init at 24.0.0
Date: Thu, 07 Aug 2025 12:24:07 +0000
Message-ID: <431463.rc2260159279@nixpkgs.nixlore.dev>
In-Reply-To: <431463.patch.7b05143104ba@nixpkgs.nixlore.dev>
References: <431463@nixpkgs.nixlore.dev> <431463.patch.7b05143104ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431463#discussion_r2260159279
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix b/pkgs/applications/editors/vscode/extensions/oracle.oracle-java/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    name = "oracle-java";
> +    publisher = "oracle";
> +    version = "24.0.0";
> +    hash = "sha256-sw+FJbpdkHABKgnRsA5tS6FYEjBD0/iVRCHHzf49Xx4=";
> +  };
> +
> +  buildInputs = [
> +    zulu24

Why is this required? Why not openjdk?
