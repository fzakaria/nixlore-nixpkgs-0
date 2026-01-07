From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Wed, 07 Jan 2026 00:47:43 +0000
Message-ID: <477149.rc2666716019@nixpkgs.nixlore.dev>
In-Reply-To: <477149.rc2665621884@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.rc2665621884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2666716019
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,45 @@ following are specific to `buildPythonPackage`:
> [...]
> +```
> +
> +See the [general documentation on fixed-point arguments](#chap-build-helpers-finalAttrs) for more details on the benefits of this pattern.
> +
> +NOTE: The following attributes, are not available in `finalAttrs`, but are available in `finalAttrs.passthru`:
> +
> +- `format`
> +- `optional-dependencies`

> As always, we could polish the wording a little. But, yes it LGTM.

I reworded it a little bit, I hope it is better.

> I still feel like a followup PR may be able to consolidate some of the "be aware: the args you pass to `buildPythonPackage` are not the same as what's in `finalAttrs`" documentation, as per my rambling in [#477149 (comment)](https://github.com/NixOS/nixpkgs/pull/477149#issuecomment-3715229527)

I agree, but I feel this topic is going under substantial changes and it might be better to document this subject once we are satisfied with the behavior :). See also my `` comment there.
