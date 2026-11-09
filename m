From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libghostty-vt: 0.1.0-unstable-2026-08-06 -> 1.0.1
Date: Mon, 09 Nov 2026 11:15:36 +0000
Message-ID: <581882.c6738676902@nixpkgs.nixlore.dev>
In-Reply-To: <581882@nixpkgs.nixlore.dev>
References: <581882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581882#issuecomment-6738676902
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [libghostty-rs](https://github.com/Uzaaft/libghostty-rs) needs a release to support libghostty-vt 1.0.0, then we can bump it for devenv. There's likely going to be a lot of bugs given how many fixes I see since 1.0 was released.
> 
> Do I understand it correctly that you are not satisfied with the current `cargoPatch` I've made for devenv (that bumps libghostty-rs to the latest `master` version) and would prefer to wait for a proper upstream libghostty-rs release instead?

There were many fixes since that commit, suggesting it's still being worked on. I'd prefer we wait until they tag a release.
