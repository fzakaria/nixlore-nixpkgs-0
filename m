From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Fri, 14 Nov 2025 13:39:03 +0000
Message-ID: <461178.rc2527542765@nixpkgs.nixlore.dev>
In-Reply-To: <461178.rc2522394801@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev> <461178.rc2522394801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#discussion_r2527542765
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

It seems available now https://github.com/NixOS/nixpkgs/pull/461526
