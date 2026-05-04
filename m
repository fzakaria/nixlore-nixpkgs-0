From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittype: init at 0.10.0
Date: Mon, 04 May 2026 20:35:03 +0000
Message-ID: <468893.rc3184351140@nixpkgs.nixlore.dev>
In-Reply-To: <468893.rc3184097038@nixpkgs.nixlore.dev>
References: <468893@nixpkgs.nixlore.dev> <468893.rc3184097038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468893#discussion_r3184351140
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gittype/package.nix b/pkgs/by-name/gi/gittype/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  meta = {
> +    description = "CLI code-typing game that turns your source code into typing challenges";
> +    homepage = "https://github.com/unhappychoice/gittype";
> +    changelog = "https://github.com/unhappychoice/gittype/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ chillcicada ];
> +    mainProgram = "gittype";
> +    broken = stdenvNoCC.hostPlatform.isAarch64;

Uh, the tests are indeed broken on my Raspberry Pi. On my MacBook, everything works fine though.
