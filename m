From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Fri, 23 Jan 2026 10:58:38 +0000
Message-ID: <482846.rc2720736686@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2719679802@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2719679802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2720736686
X-GitHub-Login: samemrecebi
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

Thanks I didn't realize, will make the changes.
