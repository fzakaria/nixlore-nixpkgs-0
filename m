From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfmt: rename attribute to jfmt-rs
Date: Sat, 17 Oct 2026 19:47:11 +0000
Message-ID: <575288.rc4304221216@nixpkgs.nixlore.dev>
In-Reply-To: <575288@nixpkgs.nixlore.dev>
References: <575288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575288#discussion_r4304221216
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -208,6 +208,8 @@
>  
>  - `tcl.mkTclDerivation` now enables `strictDeps` and `__structuredAttrs`.
>  
> +- `jfmt` was renamed to `jfmt-rs` to avoid ambiguity with other packages of the same name, such as `jfmt-java`.

generally, we don't add release notes for something that eval failures/warnings can automatically tell you, so you don't need to add a release note for this.
