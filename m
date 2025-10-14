From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.oracle.oracle-java: init at 24.1.2
Date: Tue, 14 Oct 2025 23:41:21 +0000
Message-ID: <452061.rc2430754608@nixpkgs.nixlore.dev>
In-Reply-To: <452061.patch.9d2ea77076be@nixpkgs.nixlore.dev>
References: <452061@nixpkgs.nixlore.dev> <452061.patch.9d2ea77076be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452061#discussion_r2430754608
X-GitHub-Login: ghost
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
> +    jdk25

This has no effect, the package does not build anything.
