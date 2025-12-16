From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgl: init at 0.17.0
Date: Tue, 16 Dec 2025 04:52:39 +0000
Message-ID: <469914.rc2621768841@nixpkgs.nixlore.dev>
In-Reply-To: <469914.rc2621666273@nixpkgs.nixlore.dev>
References: <469914@nixpkgs.nixlore.dev> <469914.rc2621666273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469914#discussion_r2621768841
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgl/package.nix b/pkgs/by-name/rg/rgl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Add-on Compiler for the Bedrock Edition of Minecraft";
> +    homepage = "https://github.com/ink0rr/rgl";
> +    changelog = "https://github.com/ink0rr/rgl/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      unfree
> +      mit
> +    ];
> +    mainProgram = "rgl";

> I am working on the tooling for nix along with the team.

i'm talking about standard nixpkgs tooling here...

> I agree to all of the above, however can you edit your suggestion to add platforms.windows as well? Because I will be wanted to test on windows because I do nix-on-windows and I am happy to test on windows and do possible runtime dependencies if required.

okay. not sure if that will be accepted and merged though. i guess we can try.
feel free to overwrite your previous commit with `git commit --amend` to avoid github creating messy suggestion commits.
