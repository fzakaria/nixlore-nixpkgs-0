From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 1.0rc2 -> 1.0rc3
Date: Tue, 30 Jun 2026 10:49:10 +0000
Message-ID: <536792.rc3498126117@nixpkgs.nixlore.dev>
In-Reply-To: <536792.patch.7f9f51b33e9b@nixpkgs.nixlore.dev>
References: <536792@nixpkgs.nixlore.dev> <536792.patch.7f9f51b33e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536792#discussion_r3498126117
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
> @@ -16,22 +15,17 @@
> [...]
>    pname = "openrgb";
> -  version = "1.0rc2";
> +  version = "1.0rc3";
>  
> -  src = fetchFromGitLab {
> -    owner = "CalcProgrammer1";
> +  src = fetchFromCodeberg {
> +    owner = "OpenRGB";

Q: why are we switching from GitLab to Codeberg?

The official website is still linking to GitLab. Both repos seem to closely mirror each other, with the same commit history on the default branch.

According to https://discord.com/channels/699861463375937578/699861463887773729/1505299952602059025 GitLab is still the official repo, and they have GitHub and Codeberg mirrors available.

Are you just switching to a mirror because it integrates better with the Nixpkgs package? Or did you mistake the mirror for a new official upstream?
