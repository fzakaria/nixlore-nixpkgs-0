From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lavalink: refactor
Date: Fri, 06 Mar 2026 01:38:20 +0000
Message-ID: <483466.rc2893293605@nixpkgs.nixlore.dev>
In-Reply-To: <483466@nixpkgs.nixlore.dev>
References: <483466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483466#discussion_r2893293605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -126,6 +126,8 @@
>      IMAP_CERTIFICATE_VALIDATION=false
>      ```
>  
> +- The option {option}`services.lavalink.password` has been deprecated in favor of an out of store file in {option}`services.lavalink.passwordFile`

Is it removed or ust deprecated? Because if the later, than it is not a backwards incompatible change
