From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Thu, 13 Nov 2025 08:53:01 +0000
Message-ID: <461178.rc2522394801@nixpkgs.nixlore.dev>
In-Reply-To: <461178@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#discussion_r2522394801
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -212,6 +212,8 @@
>  
>  - `lima` package now only includes the guest agent for the host's architecture by default. If your guest VM's architecture differs from your Lima host's, you'll need to enable the `lima-additional-guestagents` package by setting `withAdditionalGuestAgents = true` when overriding lima with this input.
>  
> +- `lima` has been updated from `1.2.2` to `2.0.1`. This major update includes several breaking changes, such as `/tmp/lima` no longer being mounted by default.

ref: https://github.com/NixOS/nixpkgs/issues/443568
 
* Currently under merge restriction
* Should I move this entry to `rl-2605.section.md` after it is available (2025-11-23?)?
