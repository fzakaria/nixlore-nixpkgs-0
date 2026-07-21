From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:11:15 +0000
Message-ID: <543682.rc3620852451@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620852451
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -2,65 +2,91 @@
> [...]
> +- The matching Nix helper has a known bug documented in the tool-specific section.
> +- The upstream lock file references a package that has been pulled from the registry. Regenerate the lock file with `npm install`, `yarn`, or `pnpm install` and commit the regenerated file.
> 
> -### Try to use upstream package.json {#javascript-upstream-package-json}
> +### Use upstream `package.json` {#javascript-upstream-package-json}
> 
> -Exceptions to this rule are:
> +Use the upstream `package.json` unchanged. Override it only when:

Upstream
