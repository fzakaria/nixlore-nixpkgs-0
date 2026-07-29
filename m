From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] electron_{41,42,43}: updates
Date: Wed, 29 Jul 2026 08:52:36 +0000
Message-ID: <544849.c5115334754@nixpkgs.nixlore.dev>
In-Reply-To: <544849@nixpkgs.nixlore.dev>
References: <544849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544849#issuecomment-5115334754
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544849-to-release-26.05 origin/release-26.05
cd .worktree/backport-544849-to-release-26.05
git switch --create backport-544849-to-release-26.05
git cherry-pick -x 31015bf18b923709725879797e551a1d0921099f 524354e103dfca8661ddea462e4387864553674f 9392ebbc91e995b02e4ae247937d2e5184c21d9f 2bf695d804728fd30b2001e63a5f9ff9aef7bd48 65fb975e2efc9eba6fa5f6a387b01c3798fcb403 e78328843cb1c92aa64da9913ebcfe50a4c2aa8c 4398dd27900f2ab0edbff6c21fd46ad08c9650b6 fa7a5e6cc04f5a4640e1e5817cb46676f7fc9190 acc1fac4b5fb1d2d2b794c76747c6825301463db 155fe67aa5dc371d82ef5643efb97008d017b327 c654dd70f5a18b2da3305bd908fe9e3db5c3ab82 90ba4924ca2f7a670b2c8558be7e57c5d52ae9c9 017bc3fdef12c78b9d12a5d682db6fe191cedd44 52a7fdd51b24f429b377252b3bfe9340927ad543 304c6ae4b5affc78b8c12c3a2d13cb01a64dac32 96e22e823fd6095734ea12fddda3c1dc9360cb6a 66a73d0fbca81c7861e4693bf5b8934035a4be80 154de68c3e448ad5b4dc9e306578c4237263c477 b48b3d94a9c430895ee2eaf4e3016c5c39b35dab
```
