From: "dudeofawesome" <dudeofawesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fork: init at 2.57.1
Date: Wed, 08 Oct 2025 22:38:55 +0000
Message-ID: <449687.rc2415174083@nixpkgs.nixlore.dev>
In-Reply-To: <449687.rc2415008895@nixpkgs.nixlore.dev>
References: <449687@nixpkgs.nixlore.dev> <449687.rc2415008895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449687#discussion_r2415174083
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-fork/package.nix b/pkgs/by-name/gi/git-fork/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    ln -s "$out/Applications/Fork.app/Contents/MacOS/Fork" "$out/bin/fork"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Is `with` considered an anti-pattern in general, or only for large attrsets? (meaning, should I rework the other `with`s in this package as well?
