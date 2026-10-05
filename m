From: "albertlarsan68" <albertlarsan68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kener: actually use environmentFile option
Date: Mon, 05 Oct 2026 07:41:46 +0000
Message-ID: <570000.rc4181694077@nixpkgs.nixlore.dev>
In-Reply-To: <570000.r5411356816@nixpkgs.nixlore.dev>
References: <570000@nixpkgs.nixlore.dev> <570000.r5411356816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570000#discussion_r4181694077
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -336,6 +336,8 @@
>  - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
>    notes](https://docs.temporal.io/self-hosted-guide/upgrade-server) before upgrading between versions.
>  
> +- `kener` now actually uses the `environmentFile` from the configuration.
> +

This is not really needed, as the module has been added in the same release.
