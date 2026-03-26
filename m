From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Thu, 26 Mar 2026 00:37:21 +0000
Message-ID: <436806.rc2991838159@nixpkgs.nixlore.dev>
In-Reply-To: <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2991838159
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    homepage = "https://github.com/Anuken/animdustry";
> +    downloadPage = "https://github.com/Anuken/animdustry/releases";
> +    description = "Anime gacha rhythm game";
> +    longDescription = ''
> +      The anime gacha bullet hell rhythm game that was created as a Mindustry (2022) April 1st event.
> +    '';
> +    license = with lib.licenses; [
> +      unfree

Kindly asked anuke to add a license, which now has been done :D
See https://github.com/Anuken/animdustry/commit/ce2a5b7b58297b1fe9e7df52d429130e281cfc8d

```suggestion
      gpl3Only
```
