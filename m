From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label PRs for unmaintained packages
Date: Wed, 23 Sep 2026 20:23:35 +0000
Message-ID: <565394.c5802331116@nixpkgs.nixlore.dev>
In-Reply-To: <565394@nixpkgs.nixlore.dev>
References: <565394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565394#issuecomment-5802331116
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The intent is to apply the label to any PR that doesn't have an existing maintainer, because nobody will otherwise be summoned to review those PRs.

In hindsight, this has a lot of overlap with the existing `9.needs: reviewer` label. Do we really need both?
