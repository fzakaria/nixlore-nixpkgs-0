From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.buildEnv: enable strictDeps, enable structuredAttrs
Date: Thu, 08 Oct 2026 17:50:51 +0000
Message-ID: <558534.c6065807082@nixpkgs.nixlore.dev>
In-Reply-To: <558534@nixpkgs.nixlore.dev>
References: <558534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558534#issuecomment-6065807082
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I was able to close a bunch of PRs just now because of the default `structuredAttrs` on Python packages, which is great! On the `strictDeps` side the `buildPython*` functions were already doing the correct thing, but Python environments are still lacking this. Could you take a look at this PR and do you think it's safe?

There's also a greedier option at https://github.com/NixOS/nixpkgs/pull/555734 , but that's a bit more dangerous as well :)

Edit: rebased onto new staging
