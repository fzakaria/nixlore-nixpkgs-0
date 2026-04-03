From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.3.0
Date: Fri, 03 Apr 2026 19:23:40 +0000
Message-ID: <496867.rc3034079582@nixpkgs.nixlore.dev>
In-Reply-To: <496867.patch.84324ab6969a@nixpkgs.nixlore.dev>
References: <496867@nixpkgs.nixlore.dev> <496867.patch.84324ab6969a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496867#discussion_r3034079582
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-vision/package.nix b/pkgs/by-name/al/alice-vision/package.nix
> @@ -0,0 +1,269 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +
> +  checkPhase =
> +    let
> +      disabledTests = [
> +        # Tests that can take a long time (>30 seconds) to run

i think that's not a good reason to disable them.
