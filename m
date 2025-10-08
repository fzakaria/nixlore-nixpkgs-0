From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Wed, 08 Oct 2025 21:06:00 +0000
Message-ID: <450065.c3383237055@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#issuecomment-3383237055
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We *could* technically just bump everything to `webkitgtk_4_1` and add a `meta.broken` entry. That is not *great*, but may make sense for things we expect to update eventually (e.g. cinny-desktop, i am still hoping that one upgrades to tauri v2)
