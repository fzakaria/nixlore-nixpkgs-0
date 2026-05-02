From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-mac: 2.26.10.18 -> 2.26.17.19
Date: Sat, 02 May 2026 00:34:08 +0000
Message-ID: <515683.rc3175697589@nixpkgs.nixlore.dev>
In-Reply-To: <515683.patch.23fb8081e364@nixpkgs.nixlore.dev>
References: <515683@nixpkgs.nixlore.dev> <515683.patch.23fb8081e364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515683#discussion_r3175697589
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
> @@ -10,13 +10,13 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "whatsapp-for-mac";
> -  version = "2.26.10.18";
> +  version = "2.26.17.19";

PR description still contains the template text and doesn’t summarize the update or link to an upstream changelog/release notes for 2.26.17.19. Please add a short summary and a changelog/reference so reviewers can assess potential breaking changes.
