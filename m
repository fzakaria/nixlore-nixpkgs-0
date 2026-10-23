From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchCargoVendor: make crates URL configurable
Date: Fri, 23 Oct 2026 16:28:08 +0000
Message-ID: <551591.rc4361835584@nixpkgs.nixlore.dev>
In-Reply-To: <551591.patch.1fe405a9b49c@nixpkgs.nixlore.dev>
References: <551591@nixpkgs.nixlore.dev> <551591.patch.1fe405a9b49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551591#discussion_r4361835584
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -465,6 +465,28 @@ also be used:
> [...]
> +  by the registry's `config.json`. This is useful for routing crate
> +  downloads through an internal mirror (e.g. an Artifactory or Nexus
> +  proxy) in corporate or air-gapped environments where builds cannot
> +  reach `crates.io` directly, and for pinning downloads to a mirror
> +  you control so that upstream outages or changes do not break
> +  builds. The URL follows the same substitution rules as the registry
> +  `dl` field (see the
> +  [registry index configuration](https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration)).

```suggestion
  [Cargo registry index configuration reference](https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration)).
```
