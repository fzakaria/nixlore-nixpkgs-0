From: "eduardofuncao" <eduardofuncao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squix: init at 0.4.0-beta
Date: Fri, 01 May 2026 01:09:40 +0000
Message-ID: <510711.rc3171629287@nixpkgs.nixlore.dev>
In-Reply-To: <510711.rc3170919856@nixpkgs.nixlore.dev>
References: <510711@nixpkgs.nixlore.dev> <510711.rc3170919856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510711#discussion_r3171629287
X-GitHub-Login: eduardofuncao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squix/package.nix b/pkgs/by-name/sq/squix/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = "sha256-JRmNajvCb57dMo8eggOD1m4N01p2RSK8r49pmBB56Z0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"
> +  ];
> +

@EpicEric Thanks a lot for testing it out and for the suggestion, I added the version check!
