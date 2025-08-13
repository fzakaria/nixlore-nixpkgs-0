From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [25.05] telegram-desktop: 5.13.1 -> 6.0.2, tdlib: 1.8.47 -> 1.8.52, update forks
Date: Wed, 13 Aug 2025 06:10:42 +0000
Message-ID: <433177.c3182316616@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177#issuecomment-3182316616
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you ever seen [this](https://github.com/NixOS/nixpkgs/actions/runs/16919051177/job/47940968164?pr=433177)? Is there something going wrong with your [script](https://github.com/NixOS/nixpkgs/blob/master/ci/github-script/commits.js) or is this the Github API having problems? 10 minutes is very generous, and I've never seen it time out like that...

Interesting. Indeed 10 minutes should be more than enough, having it time out like that.. is probably exactly what we'd want to catch with that timeout. It could be that this scales with the number of commits... 18 commits to check is definitely more than the regular backport. I will investigate.
