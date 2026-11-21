From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-x11: use supported bug report substitutions
Date: Sat, 21 Nov 2026 10:04:26 +0000
Message-ID: <591228.patch.f1f455fa7050@nixpkgs.nixlore.dev>
In-Reply-To: <591228@nixpkgs.nixlore.dev>
References: <591228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591228/commits/f1f455fa70503f03de373a0ed1165e896215f896
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 65daf1afebb4..bec0b6fca10d 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -207,8 +207,8 @@ installPhase() {
             fi
         done
         substituteInPlace nvidia-bug-report.sh \
-          --replace /bin/grep grep \
-          --replace /bin/ls ls
+          --replace-warn /bin/grep grep \
+          --replace-warn /bin/ls ls
         install -Dm755 nvidia-bug-report.sh $bin/bin/nvidia-bug-report.sh
     fi
 
