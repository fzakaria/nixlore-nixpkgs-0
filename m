From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: remove benaryorg
Date: Fri, 16 Oct 2026 16:44:57 +0000
Message-ID: <574904.patch.d6f8e3dbfab6@nixpkgs.nixlore.dev>
In-Reply-To: <574904@nixpkgs.nixlore.dev>
References: <574904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574904/commits/d6f8e3dbfab6c6a7b52ae208f025012b98d3e034
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At time of writing the DNS record of github.com does not consistently resolve to `140.82.121.3`.
Instead it does also resolve to `20.26.156.215` depending on which DNS server you ask.

The problem is that while `140.82.112.0/20` originates from AS36459 (`GITHU`), `20.0.0.0/11` does not.
With the shift of address, the entity responsible is AS8075 (`MSFT`).

The strong dependency on Microslop has long been an issue for me, however with this blatant switch, I see myself forced to depart GitHub for all intents and purposes.
While other migration efforts are ongoing, I figure this one would best be made known early so other maintainers are aware of this ASAP.
More practically, my personal workspace and network are completely cut off from AS8075, making it dependent on the DNS response mentioned above whether *github.com* even loads in my browser to begin with.
I am thus unable to meaningfully use the platform in any way.

If NixOS and/or nixpkgs ever migrate to a platform that would permit my participation again, feel free to reach out.

Signed-off-by: benaryorg <binary@benary.org>
---
 maintainers/maintainer-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 514b833f5708..e60065a65009 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3549,13 +3549,6 @@
     githubId = 38633150;
     keys = [ { fingerprint = "03C7 A587 74B3 F0E8 CE1F  4F8E ABBC DD77 69BC D3B0"; } ];
   };
-  benaryorg = {
-    name = "benaryorg";
-    email = "binary@benary.org";
-    github = "benaryorg";
-    githubId = 6145260;
-    keys = [ { fingerprint = "804B 6CB8 AED5 61D9 3DAD  4DC5 E2F2 2C5E DF20 119D"; } ];
-  };
   benchand = {
     name = "Ben Chand";
     email = "BenChand1995@gmail.com";
