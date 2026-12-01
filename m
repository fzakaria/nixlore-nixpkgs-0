From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pelican-wings: update OOM killer note in docs
Date: Tue, 01 Dec 2026 14:56:40 +0000
Message-ID: <596136.patch.53ac612a965c@nixpkgs.nixlore.dev>
In-Reply-To: <596136@nixpkgs.nixlore.dev>
References: <596136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596136/commits/53ac612a965c24917a444616773f534f80ac5d85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d979a56d567634326a6a08ef007e9beb413629a)
---
 nixos/modules/services/misc/pelican-wings.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-wings.md b/nixos/modules/services/misc/pelican-wings.md
index 9c762c839642..a4bbff8745c7 100644
--- a/nixos/modules/services/misc/pelican-wings.md
+++ b/nixos/modules/services/misc/pelican-wings.md
@@ -39,8 +39,8 @@ The `secretConfigurationFile` option has to be set to the absolute path of a fil
 To use Podman instead of Docker as container backend you can simply change [](#opt-services.pelican-wings.containerBackend) to `"podman"`.
 
 :::note
-If you do so, keep the OOM killer enabled on every server.
-Podman uses cgroup v2, which can't disable it, so a server with the OOM killer disabled fails to install or start with cannot disable OOM killer with cgroupv2.
+If you do so, keep the OOM killer enabled on every server. Podman uses cgroup v2, which can't disable it.
+From pelican-wings version 1.0.0-rc.4 onward the OOM killer is automatically enabled internally if Podman is used as the container backend.
 :::
 
 More information to this topic can be found [here](https://pelican.dev/docs/wings/optional-config#running-on-podman).
