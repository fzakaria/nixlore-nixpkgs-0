From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Tue, 20 Jan 2026 22:23:40 +0000
Message-ID: <480141.c3775232237@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3775232237
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/480395 and https://github.com/NixOS/nixpkgs/pull/482052 merged, this should be ready for review once rebased.

Conflicts should be resolved by:
1. Dropping 4017040a8542d39f8e13735101867c457c7c4489
   (superseded by #480395)
2. Dropping and re-creating febdae7cc5350f8159c1643753581cf62b7eb306
   (conflicts with formatted files)
3. Updating ignored hash in a53f79d10dc1f6a36769d3fed01118d2717dea3d
