From: "ewancg" <ewancg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion: TeamSpeak 3 maybe compatible with Wayland
Date: Fri, 07 Nov 2025 21:53:00 +0000
Message-ID: <459583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459583
X-GitHub-Login: ewancg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing discussion from here:

https://github.com/NixOS/nixpkgs/pull/354161#discussion_r2446622127

I have no specific end-goal with this issue, I mainly want to discuss what we can do to make TeamSpeak 3 fully usable under Wayland (because compositor-specific XWayland integrations often leave a lot to be desired.) Are there any examples of other Qt5 apps in nixpkgs that don't play nice with the QtWayland client buffer integration, and have there been workarounds that don't involve keeping them X11 exclusive?

cc @Atemu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459583
