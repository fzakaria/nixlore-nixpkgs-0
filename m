From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: add manual entry
Date: Thu, 11 Sep 2025 16:09:06 +0000
Message-ID: <430257.rc2341622226@nixpkgs.nixlore.dev>
In-Reply-To: <430257.patch.3ffa8c334681@nixpkgs.nixlore.dev>
References: <430257@nixpkgs.nixlore.dev> <430257.patch.3ffa8c334681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430257#discussion_r2341622226
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/uv.section.md b/doc/packages/uv.section.md
> @@ -0,0 +1,21 @@
> [...]
> +
> +`uv` is an extremely fast Python package installer and resolver, written in Rust.
> +It manages project dependencies and environments, with support for lockfiles, workspaces, and more.
> +
> +Due to `uv` being unaware that it is running on a NixOS system, by default, it will fetch dynamically-linked Python executables that will fail to run, as NixOS cannot run executables intended for generic Linux environments out of the box.
> +To learn more on this, please visit
> +https://nix.dev/guides/faq.html#how-to-run-non-nix-executables
> +There are two ways to mitigate this:

I imagine it will feel like:

> To learn more on this, please visit https://nix.dev/guides/faq.html#how-to-run-non-nix-executables There are two ways to mitigate this:

which will be rendered on the same line, so probably just add a line break:

```suggestion
To learn more on this, please visit
https://nix.dev/guides/faq.html#how-to-run-non-nix-executables

There are two ways to mitigate this:
```
