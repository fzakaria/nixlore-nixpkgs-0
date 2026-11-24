From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readeck: 0.23.5 -> 0.23.6
Date: Tue, 24 Nov 2026 03:28:45 +0000
Message-ID: <592404.c7121136016@nixpkgs.nixlore.dev>
In-Reply-To: <592404@nixpkgs.nixlore.dev>
References: <592404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592404#issuecomment-7121136016
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592404 --additional-package readeck.tests`
Commit: `6ebf0e0f57f059603a86f7aef5b80ed5fe47fdd5`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- readeck
- readeck.tests.readeck

---

readeck
<pre>components/randsvg/x-component_templ.go:66:51: undefined: templ.ResolveAttributeValue
components/randsvg/x-component_templ.go:79:51: undefined: templ.ResolveAttributeValue
components/randsvg/x-component_templ.go:92:51: undefined: templ.ResolveAttributeValue
components/randsvg/x-component_templ.go:105:51: undefined: templ.ResolveAttributeValue
components/randsvg/x-component_templ.go:118:51: undefined: templ.ResolveAttributeValue
components/randsvg/x-component_templ.go:131:51: undefined: templ.ResolveAttributeValue
components/randsvg/x-component_templ.go:144:51: undefined: templ.ResolveAttributeValue
components/randsvg/x-component_templ.go:206:52: undefined: templ.ResolveAttributeValue
# codeberg.org/readeck/readeck/components
components/breadcrumbs_templ.go:45:52: undefined: templ.JoinURLErrs
components/breadcrumbs_templ.go:58:52: undefined: templ.ResolveAttributeValue
components/breadcrumbs_templ.go:89:54: undefined: templ.JoinURLErrs
components/errors_templ.go:106:52: undefined: templ.JoinURLErrs
components/icon_templ.go:48:51: undefined: templ.ResolveAttributeValue
components/icon_templ.go:60:30: undefined: templ.RenderAttributes
components/icon_templ.go:78:51: undefined: templ.ResolveAttributeValue
components/icon_templ.go:91:51: undefined: templ.ResolveAttributeValue
components/icon_templ.go:104:51: undefined: templ.ResolveAttributeValue
components/icon_templ.go:117:51: undefined: templ.ResolveAttributeValue
components/icon_templ.go:117:51: too many errors</pre>
