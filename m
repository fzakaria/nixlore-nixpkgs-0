From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keyboard: 0.13.5 -> 0.13.5-unstable-2023-01-31
Date: Sun, 15 Feb 2026 17:01:31 +0000
Message-ID: <486739.rc2809706446@nixpkgs.nixlore.dev>
In-Reply-To: <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
References: <486739@nixpkgs.nixlore.dev> <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486739#discussion_r2809706446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
> @@ -26,8 +28,9 @@ buildPythonPackage rec {
>    meta = {
>      description = "Hook and simulate keyboard events on Windows and Linux";
>      homepage = "https://github.com/boppreh/keyboard";
> +    changelog = "https://github.com/boppreh/keyboard/releases";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ ulysseszhan ];

Can you move this in a separate commit please? (`python3Packages.keyboard: add ulysseszhan to maintainers`).
