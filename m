From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: fix static build
Date: Sun, 17 May 2026 19:05:17 +0000
Message-ID: <480300.c4472186301@nixpkgs.nixlore.dev>
In-Reply-To: <480300@nixpkgs.nixlore.dev>
References: <480300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480300#issuecomment-4472186301
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> doesn't build for me ?

should be fixed: i just rebased and force-pushed the PR branch. re-ran the `./result/bin/avahi-browse -a --resolve` test described in PR description.

looking through the PR activity, i had likely just based it on a bad `staging` commit when rebasing from master to staging earlier.
