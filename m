From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Tue, 02 Dec 2025 15:12:01 +0000
Message-ID: <459543.rc2581621589@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2581291236@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2581291236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2581621589
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -249,6 +249,53 @@ Code to be executed on a peripheral device or embedded controller, built by a th
> [...]
> +
> +### `lib.packageTypes.application` {#lib.packageTypes.application}
> +
> +A generic application, commonly a GUI or CLI tool.
> +
> +### `lib.packageTypes.framework` {#lib.packageTypes.framework}
> +
> +A framework used for developing or running applications.

Rails and Django are web frameworks for Ruby and Python, respectively.

Having a vaguely defined framework/library split without having (in the other direction) library/plugin split is weird though (I guess it is weirdness of the upstream specification you hope to be compatible with?)
