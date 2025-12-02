From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Tue, 02 Dec 2025 15:23:10 +0000
Message-ID: <459543.rc2581665133@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2581291236@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2581291236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2581665133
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

> Rails and Django are web frameworks for Ruby and Python, respectively.

Oh yeah 

> Having a vaguely defined framework/library split without having (in the other direction) library/plugin split is weird though (I guess it is weirdness of the upstream specification you hope to be compatible with?)

Yeah both SPDX and CycloneDX don't say anything about plug-ins. Likely because there's a bunch of different ways to do it. Although CycloneDX says this:

> All third-party and open source reusable components will likely be a library

So a dynamic library that's being used as a plugin would likely be defined as a library.
