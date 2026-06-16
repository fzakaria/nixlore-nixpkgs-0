From: "Alexander Salas Bastidas" <a.salas@ieee.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netlist2svg: add integration test file
Date: Tue, 16 Jun 2026 05:16:57 +0000
Message-ID: <532190.patch.d7396320e3b9@nixpkgs.nixlore.dev>
In-Reply-To: <532190@nixpkgs.nixlore.dev>
References: <532190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532190/commits/d7396320e3b9067449789d56360b9680f037c7bb
X-GitHub-Login: ajsb85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netlist2svg/test.v | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 pkgs/by-name/ne/netlist2svg/test.v

diff --git a/pkgs/by-name/ne/netlist2svg/test.v b/pkgs/by-name/ne/netlist2svg/test.v
new file mode 100644
index 000000000000..4763c54d6598
--- /dev/null
+++ b/pkgs/by-name/ne/netlist2svg/test.v
@@ -0,0 +1,4 @@
+module helloworld(input clk, input d, output reg q);
+    always @(posedge clk)
+        q <= d;
+endmodule
