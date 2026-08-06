From: "Valentin Silvestre" <vsilvestre.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.blackfire: 2026.7.1 -> 2026.8.1
Date: Thu, 06 Aug 2026 07:39:29 +0000
Message-ID: <549799.patch.10cb5a6ee7b2@nixpkgs.nixlore.dev>
In-Reply-To: <549799@nixpkgs.nixlore.dev>
References: <549799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549799/commits/10cb5a6ee7b226e515a557e2617ea00ccbd975e0
X-GitHub-Login: vasilvestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackfire/php-probe.nix | 42 ++++++++++++-------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/bl/blackfire/php-probe.nix b/pkgs/by-name/bl/blackfire/php-probe.nix
index a53bad84506b..03de19d8170c 100644
--- a/pkgs/by-name/bl/blackfire/php-probe.nix
+++ b/pkgs/by-name/bl/blackfire/php-probe.nix
@@ -16,47 +16,47 @@ let
   phpMajor = lib.versions.majorMinor php.version;
   inherit (stdenv.hostPlatform) system;
 
-  version = "2026.7.1";
+  version = "2026.8.1";
 
   hashes = {
     "x86_64-linux" = {
       system = "amd64";
       hash = {
-        "8.1" = "sha256-nkLVqnzw63ZftmVE1KWDPDSaiNkk8v9I+D1EipS6eYA=";
-        "8.2" = "sha256-PbZrm6fV28D4oyUW+OgRINK5ySJdnXO/ZBTliPtb4c8=";
-        "8.3" = "sha256-Yhl0UTQyQaUbMD3XAmzxqsmjxMRl2gr9S17SpFrTGto=";
-        "8.4" = "sha256-nR/um5sD0qrU91FCB3uYMqBc50IKGwsBwenJ9mSFpRA=";
-        "8.5" = "sha256-QzvH/VZ2SFSw5wioKMcM1nqcyOZq2Z1q6z3z0H/l3KE=";
+        "8.1" = "sha256-EorgMVcp3S5OpfIgUEduNxrt08sWJSvLewWPo7dogV0=";
+        "8.2" = "sha256-J0DwpOKRCGJPyeAz9xIJv4Abe6E4nnbR3yt5/r5kiuY=";
+        "8.3" = "sha256-HL/c1IDp9352oEWtwF6F8WuIVMYRnutvB3qw44F7wNc=";
+        "8.4" = "sha256-Mz1JzESM8ieBbFPvUNVto8vZCm+nNxF8p2/MCbjQGtY=";
+        "8.5" = "sha256-vl2jiWwx+76mID1QEyKyMmN36aQ06xIoo+EqNB9K9AI=";
       };
     };
     "i686-linux" = {
       system = "i386";
       hash = {
-        "8.1" = "sha256-MQBYuc3KSozbI4WPslsqWC8XwHeOOAZ46OlVxqwsNdk=";
-        "8.2" = "sha256-bJiDWWZlnHtXNg67bWjgpew5o8LIuFEPGvI5Ziooi+U=";
-        "8.3" = "sha256-WpRKROLWscmr7+IDqFpvEheaW5l2AEtCFfy46JTdHPw=";
-        "8.4" = "sha256-mMLPqB7U8iUtJbFxAOGU6ZEUd2AzFd0EeDScy1zmfwk=";
-        "8.5" = "sha256-472Bm0y/kJT75IEfno2LSG+dPDF6ODKEJURWWTQg0Fo=";
+        "8.1" = "sha256-aGu3mxpOdvzhGBXG9ZgfwbMKTk86AKlyq9NsbVJZwTg=";
+        "8.2" = "sha256-WLzaT/UOPgBd1Rg7emGyD9ZAZ2jErfQGGhLsACnZ1vM=";
+        "8.3" = "sha256-H8cAeBsMyPD3NB0Ygy4Hqtlo68jdiZoDaEMzdRO8EPQ=";
+        "8.4" = "sha256-D5e5c5s7ZpkHtxCxxx4cK5nG5+v5U/h4sEn/j2fNZwo=";
+        "8.5" = "sha256-pyPE2icBXTeYVSSqa+CgEOtOH8v6+h93FnZN8SCiZHQ=";
       };
     };
     "aarch64-linux" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-16A1dICRcNMorBAKHvD9YK6oddmrfiOy3hrHpW2KfpA=";
-        "8.2" = "sha256-Y1+CEIGQHWPNfaXevTNNiOyeV2HwX+od277s+FNsTiM=";
-        "8.3" = "sha256-PrFcGI8RlhO54jDgqpdl+he8ly+nSUVHbX6zQDLuKtA=";
-        "8.4" = "sha256-HETb8SSeDITKaeazk8K0acZkEQUzIqVnS6F6ZBqbSSo=";
-        "8.5" = "sha256-cyuHH9X3w9d4tCSKDUqaYz8Cq0z0nQFZHIR9U1CMQl4=";
+        "8.1" = "sha256-M21FKr3CkFiDpZYTi4n1yZMfXSJvhqOn5/egjyFoAkM=";
+        "8.2" = "sha256-hyGRFpl/9nCXHiIHsbZCoL9J7ngB93tB8610GbnOX0U=";
+        "8.3" = "sha256-5KnsPaZTsixF4wgeTRVh3mgrYrTY9W8SxW8Nq9ete0w=";
+        "8.4" = "sha256-kxc+zyBZxuWTV1i4dcYf8P4P7X4/ByV8EBedxW++mGw=";
+        "8.5" = "sha256-A/rWoX7ag/df8tbhp6PEU7neVrQaTbNP2n+ZJZvuJhc=";
       };
     };
     "aarch64-darwin" = {
       system = "arm64";
       hash = {
-        "8.1" = "sha256-IYKuYK4jLavOEmtvt/21m5u/BNuWQKQvqPcVYx4XEmE=";
-        "8.2" = "sha256-uitcd/WSs089ADBd5oEyJS7HObTY2N+e7CGrVy72fSE=";
-        "8.3" = "sha256-z6vDJ/k9acNM9HnQOL4OeaaQpjf/g9F85iwKHZdeCkw=";
-        "8.4" = "sha256-BzNouJIeKGzHG3rxf8u4TUOH/3mfjl4oJAdtkQbxu3Q=";
-        "8.5" = "sha256-XGgRPF4PpgOa3ZjGVIyYTZXrd0bOayek+zK6L9ZUyv4=";
+        "8.1" = "sha256-9T8wsKrfHQJbskJJHdrrb6S6bGPB1Rwl6cwdycC1JvM=";
+        "8.2" = "sha256-uro6/a3LNi/vR5Fu6e8XLjhMR++6EubPTIUc3w/yk0U=";
+        "8.3" = "sha256-GTJ1CNnKJRkHWkVHWL78ZooFEoZoXYlB299RdxSnPTc=";
+        "8.4" = "sha256-G6jVxG1muNy5D64b9nrF/7rQQD3yDEYQUhZUZyAy3qw=";
+        "8.5" = "sha256-61LxJlg+uIaEJzE29LWkn5hSLVVmn0/yUkZIpKXPbsc=";
       };
     };
   };
