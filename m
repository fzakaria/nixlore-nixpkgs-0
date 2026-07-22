From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: pnpm 9 EOL
Date: Wed, 22 Jul 2026 06:49:18 +0000
Message-ID: <529285.c5042794022@nixpkgs.nixlore.dev>
In-Reply-To: <529285@nixpkgs.nixlore.dev>
References: <529285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529285#issuecomment-5042794022
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `artalk`: Lockfile updated in git version, unreleased
* `etherpad-lite`: latest v3 should be compatible with later pnpm version, but Nixpkgs packages v2
* `firezone-server`: Too significant changes to follow how to build newer version of this package
* `karakeep`: Lockfile updated in git version, unreleased, seealso https://github.com/NixOS/nixpkgs/issues/539235#issuecomment-4904511685
* `n8n-nodes-evolution-api`: Lockfile updated in git version, unreleased
* `ocis`: Significantly falls behind upstream (5.0.9 in Nixpkgs, [8.0.6 released in 2026-07-17](https://github.com/owncloud/ocis/releases/tag/v8.0.6))
* `overlayed`: Also requires updating their GHA CI to use `actions/github-script@v8`, v7 depends on EOL Node.js 20, before I can even try to update to later pnpm versions
* `parca`: https://github.com/parca-dev/parca/pull/6367
