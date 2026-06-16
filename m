From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumble, murmur, mumble_overlay: migrate to pkgs/by-name
Date: Tue, 16 Jun 2026 20:35:48 +0000
Message-ID: <530537.rc3423870568@nixpkgs.nixlore.dev>
In-Reply-To: <530537.patch.ebf238f0871b@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev> <530537.patch.ebf238f0871b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537#discussion_r3423870568
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -20,6 +20,8 @@
> 
> +- The `mumble` and `murmur` packages no longer read the `config.mumble.jackSupport`, `config.mumble.speechdSupport` and `config.murmur.iceSupport` Nixpkgs configuration options. Configure these feature flags through `.override` instead, for example `mumble.override { jackSupport = true; }` or `murmur.override { iceSupport = false; }`.

Nit: [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line)
```suggestion
- The `mumble` and `murmur` packages no longer read the `config.mumble.jackSupport`, `config.mumble.speechdSupport` and `config.murmur.iceSupport` Nixpkgs configuration options.
  Configure these feature flags through `.override` instead, for example `mumble.override { jackSupport = true; }` or `murmur.override { iceSupport = false; }`.
```
