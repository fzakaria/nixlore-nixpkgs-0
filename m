From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Tue, 04 Aug 2026 14:36:52 +0000
Message-ID: <548713.rc3713513078@nixpkgs.nixlore.dev>
In-Reply-To: <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3713513078
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
> @@ -45,11 +45,16 @@ pkgs.makeSetupHook
> [...]
>  
>  * `name` Set the name of the hook.
>  * `propagatedBuildInputs` Runtime dependencies (such as binaries) of the hook.
>  * `depsTargetTargetPropagated` Non-binary dependencies.
>  * `meta`
>  * `passthru`
> -* `substitutions` Variables for `substituteAll`
> +* `substitutions` Variables for `substituteAll`.

This one might need update.
