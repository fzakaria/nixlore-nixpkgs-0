From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.16.4 -> 0.17.2
Date: Tue, 30 Sep 2025 15:10:53 +0000
Message-ID: <444233.c3352671881@nixpkgs.nixlore.dev>
In-Reply-To: <444233@nixpkgs.nixlore.dev>
References: <444233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444233#issuecomment-3352671881
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

We forgot to backport #433654 and #440246. Resolving manually in: https://github.com/NixOS/nixpkgs/pull/447498
