From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apophenia: init at 1.0
Date: Sat, 06 Sep 2025 10:54:57 +0000
Message-ID: <440621.c3261843571@nixpkgs.nixlore.dev>
In-Reply-To: <440621@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621#issuecomment-3261843571
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ight, I'm too tired to look at Nix code.

Anyway, `pkg` is a **branch** ref, which means it's not stable and might change with any new commit with it (and thus the hash will change too). Use tags or, if you need an untagged commit, the specific commit's hash.

Btw, why packaging a 9-y.o. revision, when there are fresher commits in the master?
