From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Tue, 04 Aug 2026 14:46:13 +0000
Message-ID: <548713.rc3713584081@nixpkgs.nixlore.dev>
In-Reply-To: <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3713584081
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
> @@ -45,11 +45,16 @@ pkgs.makeSetupHook
> [...]
> +## Default substitutions {#sec-pkgs.makeSetupHook-default-substitutions}
> +
> +`@name@`, `@pname@`, `@version@` and `@system@` are always substituted, without being listed in `substitutions`. Everything else must be declared explicitly.
> +
>  ## Attributes {#sec-pkgs.makeSetupHook-attributes}
>  
>  * `name` Set the name of the hook.
>  * `propagatedBuildInputs` Runtime dependencies (such as binaries) of the hook.

(Non-blocking)

A definition list would better fit the semantics.

Since the unordered list syntax choice predates this PR, the conversion should be done in a separate commit or PR.


```suggestion
`propagatedBuildInputs`
: Runtime dependencies (such as binaries) of the hook.
```
