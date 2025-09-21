From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.37.0
Date: Sun, 21 Sep 2025 10:33:37 +0000
Message-ID: <437003.rc2366167252@nixpkgs.nixlore.dev>
In-Reply-To: <437003.patch.bea5958c63ff@nixpkgs.nixlore.dev>
References: <437003@nixpkgs.nixlore.dev> <437003.patch.bea5958c63ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437003#discussion_r2366167252
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptcpdump/package.nix b/pkgs/by-name/pt/ptcpdump/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = {
> +    homepage = "https://github.com/mozillazg/ptcpdump/";
> +    description = "Process-aware, eBPF-based tcpdump";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ neilmayhew ];
> +  };

mainProgram = "ptcpdump";
