From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generate-answer-file: init at 2.2
Date: Thu, 09 Jul 2026 13:50:26 +0000
Message-ID: <489390.rc3552107325@nixpkgs.nixlore.dev>
In-Reply-To: <489390.rc2793683809@nixpkgs.nixlore.dev>
References: <489390@nixpkgs.nixlore.dev> <489390.rc2793683809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489390#discussion_r3552107325
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/generate-answer-file/package.nix b/pkgs/by-name/ge/generate-answer-file/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  combinePackages = dotnetCorePackages.combinePackages [
> +    sdk_8_0
> +    sdk_9_0
> +  ];
> +
> +  version = "2.2";
> +in
> +buildDotnetModule {

This should still be done. Right now the version is repeated in `version` and `src.rev` which is suboptimal.
