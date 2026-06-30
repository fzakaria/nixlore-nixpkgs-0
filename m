From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Tue, 30 Jun 2026 23:09:45 +0000
Message-ID: <536604.rc3502327627@nixpkgs.nixlore.dev>
In-Reply-To: <536604.rc3501073810@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.rc3501073810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3502327627
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -3,84 +3,69 @@
> [...]
> -  drvAttrs
> -  // {
> -    inherit name;
> -    inherit unpackPhase configurePhase buildPhase;
> +      ...
> +    }:
> +    {
> +      inherit name;

Should I also add the `post`/`preInstall` hook back too?
