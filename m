From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 07 Oct 2025 19:31:04 +0000
Message-ID: <445672.c3378426261@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3378426261
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After looking at #383165, I'd say that it works for `pkgsStatic` _accidentally_ because `emulatorAvailable` also looks at `canExecute`. I don't think we need nor want the whole iserv-proxy dance for the static "native-cross".
> 
> Seems to me the concerns on my PR and yours interact in subtle ways so I'd say we ought to get at least one of them merged so they can then be addressed together. Plently of layers on this onion to peel anyway.

Well there are clear objections to merge my PR. So I do see *this* PR as a way to build TemplateHaskell, even for the native-cross case of pkgsStatic.
