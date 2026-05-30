From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flatbuddy: init
Date: Sat, 30 May 2026 08:54:38 +0000
Message-ID: <520605.rc3328483064@nixpkgs.nixlore.dev>
In-Reply-To: <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev> <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605#discussion_r3328483064
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Flatpak development swiss army knife";
> +    longDescription = ''Flatpak development swiss army knife: Build, develop, update and debug flatpak applications easier.'';
> +    homepage = "https://github.com/tulilirockz/flatbuddy";
> +    changelog = "https://github.com/tulilirockz/flatbuddy/releases/tag/v${finalAttrs.version}";

No tags defined in the github repository, so this leads to 404. Can't find a changelog there, so it might be best to remove it

```suggestion
```
