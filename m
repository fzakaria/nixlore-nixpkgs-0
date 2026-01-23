From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Fri, 23 Jan 2026 05:36:00 +0000
Message-ID: <482846.rc2719679802@nixpkgs.nixlore.dev>
In-Reply-To: <482846.patch.0422085da960@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.patch.0422085da960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2719679802
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://citron-emu.org";
> +    changelog = "https://git.citron-emu.org/";
> +    description = "Nintendo Switch emulator for PC";
> +    mainProgram = "citron";
> +    platforms = [ "x86_64-linux" ];
> +    license = lib.licenses.gpl3;

icons use different license. https://git.citron-emu.org/Citron/Emulator/commit/bc992b9bdc256f39fe3ddf5d067a17a6dab3877f
