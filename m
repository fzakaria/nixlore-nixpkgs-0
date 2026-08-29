From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 29 Aug 2026 17:29:56 +0000
Message-ID: <556271.rc3887214887@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc3883447623@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc3883447623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r3887214887
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -391,6 +391,15 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
>  
>  If needed, set `dontPnpmConfigure = true;` to fully disable `pnpmConfigHook` without removing it from inputs manually.
>  
> +`pnpmConfigHook` also strips pnpm's install state — any file named `.modules.yaml` or `.pnpm-workspace-state-v1.json`, at any depth in any output, since a package can install `node_modules` as the output root — after `fixupPhase` and again after `installCheckPhase`.

Rewrote it as an introduction followed by when/why. Added the `grep` output as an example.
