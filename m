From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] First class team reviews (try #2)
Date: Sat, 07 Feb 2026 12:59:47 +0000
Message-ID: <487955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487955
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as https://github.com/NixOS/nixpkgs/pull/456481, but with an additional commit to fix the problem that caused the need for a revert: https://github.com/NixOS/nixpkgs/pull/487507

I now tested it "in production" by manually changing the code locally to pretend that I'd have to be requested for a PR, which worked: https://github.com/NixOS/nixpkgs/pull/471082#event-22609555099 

Cc @philiptaron, @MattSturgeon, @mdaniels5757, @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487955
base-commit: a53c4fd4c9a24e6f355bb69bc5cf562e55a5944b
