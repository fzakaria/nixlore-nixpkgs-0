From: "xZecora" <xZecora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turnstile: init at 0.1.11
Date: Sun, 26 Jul 2026 03:43:06 +0000
Message-ID: <544378.rc3651679784@nixpkgs.nixlore.dev>
In-Reply-To: <544378.rc3643065726@nixpkgs.nixlore.dev>
References: <544378@nixpkgs.nixlore.dev> <544378.rc3643065726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544378#discussion_r3651679784
X-GitHub-Login: xZecora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnstile/package.nix b/pkgs/by-name/tu/turnstile/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/chimera-linux/turnstile";
> +    description = "This program waits for user logins and then runs the associated user-service manager";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ vitrial ];
> +    platforms = platforms.linux;

I believe you're correct, though I'm unable to test things outside of linux myself. I simply removed the platforms setting as I see most packages seem to. Let me know if I should approach this differently.
