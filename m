From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidekeeper-cli: init at v2026.5.17.4
Date: Sat, 23 May 2026 21:33:44 +0000
Message-ID: <522094.rc3293509806@nixpkgs.nixlore.dev>
In-Reply-To: <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
References: <522094@nixpkgs.nixlore.dev> <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522094#discussion_r3293509806
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidekeeper-cli/package.nix b/pkgs/by-name/ti/tidekeeper-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/OpenNerdz/tidekeeper-cli";
> +    description = "Fork of Tidal-DL; an application that lets you download videos and tracks from Tidal.";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.xeni ];
> +    platforms = lib.platforms.all;
> +    mainProgram = "tidekeeper-cli";

```suggestion
    mainProgram = "tidekeeper";
```

There is no `$out/bin/tidekeeper-cli`, only `$out/bin/tidekeeper`.
