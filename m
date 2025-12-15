From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 09:27:41 +0000
Message-ID: <470684.rc2618637355@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc2618493434@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc2618493434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2618637355
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "software defined receiver for Wireless-M-Bus with RTL-SDR";
> +    downloadPage = "https://github.com/xaelsouth/rtl-wmbus";
> +    license = lib.licenses.bsd2;
> +    mainProgram = "rtl_wmbus";
> +  };

I'll add myself there once the PR is ready, as I need to add myself to maintainers.nix first I'd like to do this as late as possible to simplify rebasing
