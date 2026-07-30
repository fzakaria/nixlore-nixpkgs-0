From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] nixos/nspawn-container: remove outdated comment and flush
Date: Thu, 30 Jul 2026 22:40:42 +0000
Message-ID: <547573.patch.08e0e1b6673c@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/08e0e1b6673c68e7419072c034273af3bf60fbe9
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nspawn-container/run-nspawn/src/run_nspawn/__init__.py      | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index 7c439b729358..bbf4edcc7cb2 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -212,8 +212,6 @@ def run(
         )
         print(
             f"systemd-nspawn's PID is {cp.pid}",
-            # Need to flush stdout before systemd-nspawn gets exec-ed.
-            flush=True,
         )
 
         try:
