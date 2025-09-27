From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl2-ssh-agent: init at 0.9.6
Date: Sat, 27 Sep 2025 15:42:42 +0000
Message-ID: <444409.rc2384219188@nixpkgs.nixlore.dev>
In-Reply-To: <444409.patch.db30e414690c@nixpkgs.nixlore.dev>
References: <444409@nixpkgs.nixlore.dev> <444409.patch.db30e414690c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444409#discussion_r2384219188
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsl2-ssh-agent/package.nix b/pkgs/by-name/ws/wsl2-ssh-agent/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  # Need to disable some tests that require Windows to pass
> +  checkFlags = [ "-skip=^Test(RepeaterNormal|ServerNormal|ServerMultipleAccess|ServerRestart)$" ];
> +
> +  meta = {
> +    description = "A bridge from WSL2 ssh client to Windows ssh-agent.exe service";
> +    homepage = "https://github.com/mame/wsl2-ssh-agent";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Add mainProgram
