From: "jpwilliams" <jpwilliams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 12:35:42 +0000
Message-ID: <430097.rc2247869956@nixpkgs.nixlore.dev>
In-Reply-To: <430097.rc2247865268@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev> <430097.rc2247865268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097#discussion_r2247869956
X-GitHub-Login: jpwilliams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "The developer platform for easily building reliable workflows";
> +    homepage = "https://www.inngest.com/";
> +    license = lib.licenses.sspl;
> +    maintainers = with lib.maintainers; [ ];

> @acid-bong: You still ignored Copilot's suggestion to add yourself to maintainers

Ack! Added. 🙂
