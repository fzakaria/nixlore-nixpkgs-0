From: "s0me1newithhand7s" <s0me1newithhand7s@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-notes-26.11: add bpfilter module
Date: Sat, 18 Jul 2026 19:24:50 +0000
Message-ID: <543303.patch.aa0da70754a7@nixpkgs.nixlore.dev>
In-Reply-To: <543303@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303/commits/aa0da70754a7ec058a6090f38e335ea531b67048
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: s0me1newithhand7s <s0me1newithhand7s@gmail.com>
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 15365b49c57e..c36b94e44977 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -58,6 +58,9 @@
 
 - [NordVPN](https://github.com/NordSecurity/nordvpn-linux), a NordVPN client for linux. Available as [services.nordvpn](options.html#opt-services.nordvpn.enable).
 
+- [bpfilter](https://github.com/facebook/bpfilter), an eBPF-based packet filtering framework for linux. Available as [networking.bpfilter](#opt-networking.bpfilter.enable)
+  Requires Linux kernel version 6.12 or later.
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
