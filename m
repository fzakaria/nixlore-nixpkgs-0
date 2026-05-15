From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script: npm audit fix
Date: Fri, 15 May 2026 22:56:32 +0000
Message-ID: <520287.r4301857934@nixpkgs.nixlore.dev>
In-Reply-To: <520287@nixpkgs.nixlore.dev>
References: <520287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520287#pullrequestreview-4301857934
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Bumps transitive deps without touching the version constraints in `package.json`. SGTM.

Q: the github-script `package.json`'s dependencies are supposed to mirror the dependencies used by the github-script action.  
Are the version constraints still up to date? If not, we can handle that separately.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
