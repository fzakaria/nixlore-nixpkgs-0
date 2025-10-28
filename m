From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Tue, 28 Oct 2025 20:57:26 +0000
Message-ID: <456138.rc2471017316@nixpkgs.nixlore.dev>
In-Reply-To: <456138.rc2465223588@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.rc2465223588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2471017316
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -726,7 +726,7 @@ rec {
>          pkgsTargetTarget = otherSplices.selfTargetTarget;
>        };
>        spliced = extra spliced0 // spliced0 // keep self;
> -      self = f self // {
> +      self = f spliced0 // {

(keeping this thread open, although not relevant anymore, because the commit was taken out again - will reference this thread in the follow up PR)
