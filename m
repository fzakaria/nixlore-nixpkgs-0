From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] humanshell: init at 1.0.3
Date: Thu, 08 Jan 2026 14:01:48 +0000
Message-ID: <478044.rc2672481060@nixpkgs.nixlore.dev>
In-Reply-To: <478044.patch.9d737ebba781@nixpkgs.nixlore.dev>
References: <478044@nixpkgs.nixlore.dev> <478044.patch.9d737ebba781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478044#discussion_r2672481060
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    platforms = lib.platforms.unix;
> +    longDescription = ''
> +      A command-line tool that translates human expressions into shell commands
> +      using the Anthropic API and Open AI API.
> +    '';
> +    mainProgram = "hs";
> +  };
> +}

```suggestion
})
```
