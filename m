From: "nickthegroot" <nickthegroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Fri, 21 Nov 2025 18:13:06 +0000
Message-ID: <449374.rc2550591785@nixpkgs.nixlore.dev>
In-Reply-To: <449374.rc2548654104@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev> <449374.rc2548654104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#discussion_r2550591785
X-GitHub-Login: nickthegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playball/package.nix b/pkgs/by-name/pl/playball/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/paaatrick/playball/releases/tag/v${version}";
> +    description = "Watch MLB games from the comfort of your own terminal";
> +    mainProgram = "playball";
> +    homepage = "https://github.com/paaatrick/playball";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nickthegroot ];

Ack, sorry about that. Fixed it earlier but must've gotten lost in the rebase. Fixed in 1803ac17ae5139617e9eb03c357af866b8e2b07e
