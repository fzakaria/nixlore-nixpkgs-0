From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 1.1
Date: Fri, 11 Sep 2026 01:38:45 +0000
Message-ID: <557061.rc3985174815@nixpkgs.nixlore.dev>
In-Reply-To: <557061.rc3885635693@nixpkgs.nixlore.dev>
References: <557061@nixpkgs.nixlore.dev> <557061.rc3885635693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557061#discussion_r3985174815
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    homepage = "https://github.com/udem-dlteam/pnut";
> +    changelog = "https://github.com/udem-dlteam/pnut/releases/tag/pnut-${finalAttrs.version}";
> +    license = lib.licenses.bsd2;
> +    teams = [ lib.teams.ngi ];
> +    mainProgram = "pnut";
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-linux"

i honestly don't think this is worth it... who still uses i386...
