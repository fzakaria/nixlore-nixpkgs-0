From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Wed, 05 Aug 2026 19:19:38 +0000
Message-ID: <548713.rc3723364969@nixpkgs.nixlore.dev>
In-Reply-To: <548713.rc3721941737@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.rc3721941737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3723364969
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
> @@ -12,7 +12,7 @@ pkgs.makeSetupHook {
>  } ./script.sh
>  ```
>  
> -### setup hook that depends on the hello package and runs hello and @shell@ is substituted with path to bash {#sec-pkgs.makeSetupHook-usage-example}
> +### Setup hook that depends on the hello package and runs hello and @shell@ is substituted with path to bash {#sec-pkgs.makeSetupHook-usage-example}

I might just drop it and leave it for some treewide that fixes casing issues.
