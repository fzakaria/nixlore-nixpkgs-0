From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimstack: init at 1.1.0
Date: Sat, 31 Oct 2026 05:10:53 +0000
Message-ID: <581142.rc4430635460@nixpkgs.nixlore.dev>
In-Reply-To: <581142.patch.61b5921860b2@nixpkgs.nixlore.dev>
References: <581142@nixpkgs.nixlore.dev> <581142.patch.61b5921860b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581142#discussion_r4430635460
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimstack/package.nix b/pkgs/by-name/ri/rimstack/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  meta = {
> +    description = "Mod manager for RimWorld";
> +    homepage = "https://github.com/TheForgotten69/RimStack";
> +    changelog = "https://github.com/TheForgotten69/RimStack/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ neolouker ];
> +    mainProgram = "rimstack";
> +    platforms = [ "x86_64-linux" ];

Seems like this is available on darwin too
