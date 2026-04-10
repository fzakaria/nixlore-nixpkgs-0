From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Fri, 10 Apr 2026 20:19:02 +0000
Message-ID: <506700.c4226510915@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4226510915
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean tests based on evaluation result instead of build outptus.

Uhm, once we drop `texlive.combine`, that won't be necessary anymore. The actuall overrides we are interested in are very simple (adding packages, adding docs, and *gasp* setting the default paper size to letter vs A4). We are already testing those, and the paper size will need a new test to check that the configuration actually makes it to TeX.

So I suggest not adding more tests here (I am being a bit lazy, I know).
