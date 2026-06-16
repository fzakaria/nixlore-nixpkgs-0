From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zen-notes: init at v2.3.0
Date: Tue, 16 Jun 2026 19:51:00 +0000
Message-ID: <531304.rc3423597722@nixpkgs.nixlore.dev>
In-Reply-To: <531304.patch.c25f5c5a866f@nixpkgs.nixlore.dev>
References: <531304@nixpkgs.nixlore.dev> <531304.patch.c25f5c5a866f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531304#discussion_r3423597722
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-notes/package.nix b/pkgs/by-name/ze/zen-notes/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "Keyboard-first local Markdown notes with Vim motions, diagrams, and MCP integration";
> +    homepage = "https://github.com/ZenNotes/zennotes";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ voidwalter ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "zennotes";
> +  };
> +})

If we do build from source, we can use a standard `stdenv.mkDerivation` to do it.
