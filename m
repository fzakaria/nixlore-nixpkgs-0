From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 17:47:59 +0000
Message-ID: <589077.rc4589351902@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588827265@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588827265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4589351902
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +A revert is justified in the following cases:
> +
> +- The change breaks evaluation, a build, or a NixOS test.
> +- The change breaks the channels or Hydra, or it blocks CI for other contributors.
> +- The change introduces a security exposure.
> +- The change breaks a valid use case, or a public interface on which the users rely.
> +  Examples include [public library functions](./lib), [module options](./nixos), and package `passthru` attributes.
> +- The change causes data loss, or it breaks existing user configuration and a fix cannot wait.

Do we agree that data loss is never acceptable, even in the context of security issues?
