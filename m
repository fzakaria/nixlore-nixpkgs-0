From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init dmemcg booster at 0.1.3
Date: Mon, 16 Nov 2026 16:23:48 +0000
Message-ID: <555970.rc4588384653@nixpkgs.nixlore.dev>
In-Reply-To: <555970.rc4517499183@nixpkgs.nixlore.dev>
References: <555970@nixpkgs.nixlore.dev> <555970.rc4517499183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555970#discussion_r4588384653
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmemcg-booster/package.nix b/pkgs/by-name/dm/dmemcg-booster/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "dmemcg-booster";
> +    description = "Service for enabling and controlling dmem cgroup limits for boosting foreground games";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Not sure where we hardcode this but fixed.
