From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Fri, 01 Aug 2025 16:58:33 +0000
Message-ID: <430136.rc2248444953@nixpkgs.nixlore.dev>
In-Reply-To: <430136.rc2248237093@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev> <430136.rc2248237093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#discussion_r2248444953
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conman/package.nix b/pkgs/by-name/co/conman/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = [
> +    freeipmi # For libipmiconsole.so.2
> +    tcp_wrappers # For libwrap.so.0
> +    expect # For conman/*.exp scripts
> +  ];
> +
> +  meta = with lib; {
> +    description = "ConMan: The Console Manager";

Changed
