From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Identify blocking issues and build failures for Git v3
Date: Thu, 08 Oct 2026 15:21:26 +0000
Message-ID: <571767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571767
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v3 breaking changes tracking issue: #567918 

This issue exists to track what has been done and what still needs to be done to identify things that might block Nixpkgs adopting Git v3.

My current plan is to try to build as much as I can with `withBreakingChanges = true` enabled in Git, and raise new tickets to track individual problems as required.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571767
