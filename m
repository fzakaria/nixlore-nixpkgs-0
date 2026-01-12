From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 12 Jan 2026 17:59:52 +0000
Message-ID: <479132.rc2683317021@nixpkgs.nixlore.dev>
In-Reply-To: <479132.r3651952994@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.r3651952994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2683317021
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -200,26 +191,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> 
>    passthru = {
>      jsonschema = "${placeholder "out"}/share/opencode/schema.json";
> -    tests.version = testers.testVersion {
> -      package = finalAttrs.finalPackage;
> -      command = "HOME=$(mktemp -d) opencode --version";
> -      inherit (finalAttrs) version;
> -    };

Cool, if that works.
