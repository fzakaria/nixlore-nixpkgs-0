From: "srghma" <srghma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 21 Dec 2025 08:09:06 +0000
Message-ID: <459756.rc2637667742@nixpkgs.nixlore.dev>
In-Reply-To: <459756.rc2506942266@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.rc2506942266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r2637667742
X-GitHub-Login: srghma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    tar -xzf $src -C $out/bin
> +    chmod +x $out/bin/agevault
> +  '';
> +
> +  meta = with lib; {
> +    description = "Directory encryption tool using age file encryption";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

fixed
