From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:07:14 +0000
Message-ID: <543682.rc3620828006@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620828006
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -2,65 +2,91 @@
> [...]
> +## General principles {#javascript-general-principles}
> 
> -This can be a problem if upstream is using the latest and greatest and you are trying to use an earlier version of node.
> -Some cryptic errors regarding V8 may appear.
> +Consider these principles in priority order.
> 
> -### Try to respect the package manager originally used by upstream (and use the upstream lock file) {#javascript-upstream-package-manager}
> +### Match upstream's Node.js version {#javascript-upstream-node-version}

Avoid the term upstream.
