From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Thu, 14 May 2026 20:00:09 +0000
Message-ID: <519655.rc3243938967@nixpkgs.nixlore.dev>
In-Reply-To: <519655.rc3237508831@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.rc3237508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3243938967
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -16,7 +16,9 @@
> 
> -- Create the first release note entry in this section!
> +- [services.bazarr](#opt-services.bazarr.enable) now disables Bazarr's built-in
> +  analytics and auto-update by default. Both can be re-enabled via
> +  [`services.bazarr.settings`](#opt-services.bazarr.settings).

It's backwards incompatible because it existing users will have a silent change to behavior: analytics will stop sending and in-app update checks will stop. Both arguably positive, but it's still behavior shifts without user opt-in. I read "Other Notable Changes" as being for new features that are purely opt-in.
