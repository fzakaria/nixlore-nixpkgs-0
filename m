From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Wed, 17 Sep 2025 10:14:36 +0000
Message-ID: <443662.rc2355016504@nixpkgs.nixlore.dev>
In-Reply-To: <443662.rc2354470101@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.rc2354470101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2355016504
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      Service clusters through the Model Context Protocol. It translates natural
> +      language requests into AKS operations and provides cluster information,
> +      network details, and resource management capabilities.
> +    '';
> +    homepage = "https://github.com/Azure/aks-mcp";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];
> +    platforms = platforms.unix; # Now supports both Linux and macOS with withoutebpf

This should not be needed if all platforms (at least that nix currently runs on) are supported.
