From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 18:57:20 +0000
Message-ID: <487711.rc3494049280@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3493488749@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3493488749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3494049280
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    mainProgram = "electronProject";
> +    description = "electron project";
> +  };
> +})

There's no need to simplify it either, people write more than npm program.
