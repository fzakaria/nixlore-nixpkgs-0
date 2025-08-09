From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.oracle.oracle-java: init at 24.0.0
Date: Sat, 09 Aug 2025 10:15:06 +0000
Message-ID: <431463.rc2264644336@nixpkgs.nixlore.dev>
In-Reply-To: <431463.rc2260159279@nixpkgs.nixlore.dev>
References: <431463@nixpkgs.nixlore.dev> <431463.rc2260159279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431463#discussion_r2264644336
X-GitHub-Login: Kiyotoko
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

This extension requires a JDK that at least supports Java 24. Zulu is a OpenJDK build that I have used in the past, but I can replace it with `jdk24`.
