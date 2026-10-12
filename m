From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minio: drop, minio-client: mark with knownVulnerabilities
Date: Mon, 12 Oct 2026 16:08:27 +0000
Message-ID: <572974.rc4250071162@nixpkgs.nixlore.dev>
In-Reply-To: <572974.patch.5253e078ddc2@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev> <572974.patch.5253e078ddc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974#discussion_r4250071162
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -88,6 +88,8 @@
>  
>  - `keychain` has been updated to 3.x.x, which is a major and breaking rewrite of the program, including its CLI arguments. See [v3](https://github.com/danielrobbins/keychain/releases/tag/3.0.0) release notes for details and migration.
>  
> +- `minio-client` is no longer maintained and scheduled for removal in 27.05.

This currently doesn't mention that minio was dropped, not quite sure if and how nixpkgs and nixos release notes are suppossed to work together.

(I've also seen some `services.*` mention in the nixpkgs relase notes so i didn't try to work it out by looking at what is currently present because that seems wrong.)
