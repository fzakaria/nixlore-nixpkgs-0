From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfixtools: remove
Date: Sun, 16 Aug 2026 22:49:16 +0000
Message-ID: <553098.rc3793006696@nixpkgs.nixlore.dev>
In-Reply-To: <553098.rc3791861125@nixpkgs.nixlore.dev>
References: <553098@nixpkgs.nixlore.dev> <553098.rc3791861125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553098#discussion_r3793006696
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -464,7 +464,7 @@
>  
>  - `services.pds` has been renamed to `services.bluesky-pds`.
>  
> -- `services.pfix-srsd` now automatically integrates with the local Postfix instance, when enabled. This behavior can disabled using the [services.pfix-srsd.configurePostfix](#opt-services.pfix-srsd.configurePostfix) option.

when I first opened the PR, there was a failure building the manual.  Apparently it checks that options referenced in the manual actually exist -- nice, but I didn't know about it until yesterday!  :)
