From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcv: init at v0.3.1
Date: Fri, 23 Jan 2026 21:40:21 +0000
Message-ID: <483145.rc2722935107@nixpkgs.nixlore.dev>
In-Reply-To: <483145.patch.0706b85cf06c@nixpkgs.nixlore.dev>
References: <483145@nixpkgs.nixlore.dev> <483145.patch.0706b85cf06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483145#discussion_r2722935107
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "TUI (Terminal User Interface) tool for monitoring Docker containers and Docker Compose applications";
> +    homepage = "https://github.com/tokuhirom/dcv";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ FelixLusseau ];
> +    mainProgram = "dcv";
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "TUI (Terminal User Interface) tool for monitoring Docker containers and Docker Compose applications";
    homepage = "https://github.com/tokuhirom/dcv";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ FelixLusseau ];
    mainProgram = "dcv";
    platforms = lib.platforms.linux;
  };
```
