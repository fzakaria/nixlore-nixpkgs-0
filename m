From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticketbooth: init at 1.2.0
Date: Sun, 05 Oct 2025 10:00:48 +0000
Message-ID: <448645.rc2404395324@nixpkgs.nixlore.dev>
In-Reply-To: <448645.patch.40d65767fab9@nixpkgs.nixlore.dev>
References: <448645@nixpkgs.nixlore.dev> <448645.patch.40d65767fab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448645#discussion_r2404395324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticketbooth/package.nix b/pkgs/by-name/ti/ticketbooth/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/aleiepure/ticketbooth/releases/tag/${src.tag}";
> +    description = "Keep track of your favorite shows";
> +    homepage = "https://github.com/aleiepure/ticketbooth";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "ticketbooth";
> +    maintainers = [ lib.maintainers.dotlambda ];

No.
