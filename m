From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: 0.36.0 -> 0.37.0
Date: Tue, 09 Jun 2026 09:47:21 +0000
Message-ID: <522181.c4658529343@nixpkgs.nixlore.dev>
In-Reply-To: <522181@nixpkgs.nixlore.dev>
References: <522181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522181#issuecomment-4658529343
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, when running nixpkgs-review you can use `-a` to build an "additional" package. This can be useful for checking passthru tests that don't show up in the rebuild comparison: `-a oxidized.tests`.

Also, if you wait for r-ryantm to automatically run your update script, then you'll be able to approve its PR yourself, as package maintainer, and merge it using the Nixpkgs merge-bot.
