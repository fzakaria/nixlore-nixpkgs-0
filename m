From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: enable structuredAttrs
Date: Fri, 28 Aug 2026 08:47:15 +0000
Message-ID: <551467.c5450424800@nixpkgs.nixlore.dev>
In-Reply-To: <551467@nixpkgs.nixlore.dev>
References: <551467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551467#issuecomment-5450424800
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that after this is done, it might be useful to heavily rewrite cc-wrapper to better take advantage of bash arrays.

I agree this could be improved with the new functionality that will be available - but this is one of the few remaining low-level packages that do not have `__structuredAttrs` enabled and it would be a big help for the `strictDepsByDefault`/`structuredAttrsByDefault` migration if the cache at least provides a solid basis of compilers/interpreters.

So I would like to have this simple PR merged (especially since the implementation is `__structuredAttrs` compliant already) before more complicated efforts are made, similarly to bintools-wrapper.
