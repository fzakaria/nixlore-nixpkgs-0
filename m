From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Check request] Add check verifying change log url.
Date: Wed, 22 Apr 2026 21:41:12 +0000
Message-ID: <512542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512542
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(#512354) inspired me.
Before it Vivify’s change log would look like ‘https://github.com/jannis-baum/Vivify/releases/tag/vv1.x.x’ because a small error and it pointed to a non existent web page. It went unnoticed for months.

We should implement a simple test verifying that change log url don’t 404. Who knows if there is other such errors.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512542
