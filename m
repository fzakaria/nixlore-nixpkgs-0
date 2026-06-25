From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: deprecate shell_interact()
Date: Thu, 25 Jun 2026 08:30:37 +0000
Message-ID: <535097.rc3472954019@nixpkgs.nixlore.dev>
In-Reply-To: <535097@nixpkgs.nixlore.dev>
References: <535097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535097#discussion_r3472954019
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -87,7 +87,7 @@
>  
>  ### Deprecations {#sec-nixpkgs-release-26.11-lib-deprecations}
>  
> -- Create the first release note entry in this section!
> +- The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.

Needs to be reversed, I always confuse this and the nixos rl notes 🫠
