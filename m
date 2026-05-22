From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Fri, 22 May 2026 13:07:58 +0000
Message-ID: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #520485

I followed the instructions of the "PATCH POLICY" so the patch should be formatted as expected.


I added a small comment as recommended by @nikstur .

I guess it'll only go to 26.11 now, what about 26.05? Should I open another PR or could you add the `backport` label?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523026
base-commit: 47ef28e66aba68ad65b06263bb65baaa9273503a
