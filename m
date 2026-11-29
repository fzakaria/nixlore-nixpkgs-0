From: "brutalsam96" <brutalsam96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sun, 29 Nov 2026 21:49:16 +0000
Message-ID: <594651.rc4733331952@nixpkgs.nixlore.dev>
In-Reply-To: <594651.rc4731118927@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev> <594651.rc4731118927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651#discussion_r4733331952
X-GitHub-Login: brutalsam96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine-install-ng/src/config.rs b/pkgs/by-name/li/limine-install-ng/src/config.rs
> @@ -36,11 +36,31 @@ pub struct InstallConfig {
>      /// `0` keeps every generation.
>      pub max_generations: usize,
>      pub extra_entries: String,
> +    #[serde(default)]
> +    pub extra_entries_position: ExtraEntriesPosition,
> +    /// Whether the generation folders start expanded in the menu.
> +    #[serde(default = "default_true")]
> +    pub expand_generations: bool,

Thanks for pointing it out, not quite proficient in Rust yet.
