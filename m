From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdress: init at 0.5.2
Date: Mon, 21 Jul 2025 15:22:40 +0000
Message-ID: <426511.rc2219537093@nixpkgs.nixlore.dev>
In-Reply-To: <426511.rc2218104678@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev> <426511.rc2218104678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511#discussion_r2219537093
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Self-hosted Lightning Address Server";
> +    homepage = "https://github.com/${owner}/${pname}";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +  };
> +}

Requested changes applied. I have added myself to the maintainers list.
