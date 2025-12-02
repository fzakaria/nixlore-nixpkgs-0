From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Tue, 02 Dec 2025 13:51:39 +0000
Message-ID: <459543.rc2581291236@nixpkgs.nixlore.dev>
In-Reply-To: <459543.patch.bb6ef1f994f2@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.patch.bb6ef1f994f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2581291236
X-GitHub-Login: SuperSandro2000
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

So something like rails, gcc, go, rust or django?
