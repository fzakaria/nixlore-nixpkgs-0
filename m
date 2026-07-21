From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:03:41 +0000
Message-ID: <543682.rc3620806117@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620806117
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -2,65 +2,91 @@
> [...]
> -If you find you are lacking inspiration for packaging JavaScript applications, the links below might prove useful.
> -Searching online for prior art can be helpful if you are running into solved problems.
> +Search existing Nix code for prior art before writing a new package.
> 
> -### Github {#javascript-finding-examples-github}
> +### GitHub {#javascript-finding-examples-github}
> 
> -- Searching Nix files for `yarnConfigHook`: <https://github.com/search?q=yarnConfigHook+language%3ANix&type=code>

I guess we can drop this entirely people know how to use grep. That is assumed prior knowledge.
