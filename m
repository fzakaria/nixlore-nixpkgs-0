From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 14:34:22 +0000
Message-ID: <500782.rc2953874602@nixpkgs.nixlore.dev>
In-Reply-To: <500782.rc2953864967@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.rc2953864967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2953874602
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md

I'm also starting to think it may make sense to do the pure rename stuff first as it is pretty straightforward. Then we can do the state directory migration in a later PR. (It is a touch surprising that `services.seerr` creates `/var/lib/jellyseerr` but it doesn't break anything.)
