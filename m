From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] discord: use distro layout for stable and Darwin
Date: Wed, 13 May 2026 09:26:13 +0000
Message-ID: <515876.c4439408654@nixpkgs.nixlore.dev>
In-Reply-To: <515876@nixpkgs.nixlore.dev>
References: <515876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515876#issuecomment-4439408654
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515876-to-release-25.11 origin/release-25.11
cd .worktree/backport-515876-to-release-25.11
git switch --create backport-515876-to-release-25.11
git cherry-pick -x f069e07d2bff540335b01f31920c54c6877f5e97 b45dc30858ce125bb5ba6d117a2072df10783909 a7c378c095f4f13bd1be524c4f668dd95e60259b 48dd7b3c34fff167391ced88bc97a1b66e7cd353 0f6c97b536c10d40518fb2dbc28e5b747f137374 fda82730c08c4dc68f53917f8530a635aae60279 19aa7391cae79ed6b97917f5f331ddee0fc476cb b851333c77487f0e6a680bc0305d4b321b4ca0df b7c15d7f2e30e0db5549f1deb97eb2519fde1233 2a82a95464b9aae569a39e9018cf12e25b3d9fc3 b49b623ae22c544c250e891d3fdbec82ed5f3393
```
