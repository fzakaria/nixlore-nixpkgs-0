From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Tue, 02 Dec 2025 14:50:11 +0000
Message-ID: <459543.rc2581523468@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2581291236@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2581291236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2581523468
X-GitHub-Login: RossComputerGuy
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

Aren't those languages? A framework would be like Flutter or Qt.
