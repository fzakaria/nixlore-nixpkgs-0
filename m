From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.qdldl: portable separator
Date: Sat, 20 Sep 2025 14:48:11 +0000
Message-ID: <444660.patch.895b62aa0e3e@nixpkgs.nixlore.dev>
In-Reply-To: <444660@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660/commits/895b62aa0e3e9ff55c17e9dd9349ec06e4760f85
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Grimmauld <soeren@benjos.de>
---
 pkgs/development/python-modules/qdldl/use-qdldl.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qdldl/use-qdldl.patch b/pkgs/development/python-modules/qdldl/use-qdldl.patch
index 7a8dd7b46f0e..a653ffea5639 100644
--- a/pkgs/development/python-modules/qdldl/use-qdldl.patch
+++ b/pkgs/development/python-modules/qdldl/use-qdldl.patch
@@ -80,7 +80,7 @@ index edb50ed..c0e4c23 100644
                    sources=glob(os.path.join('cpp', '*.cpp')),
                    include_dirs=[os.path.join('c'),
 -                                os.path.join('c', 'qdldl', 'include'),
-+                                "@qdldl@/include",
++                                os.path.join("@qdldl@", "include"),
                                  get_pybind_include(),
                                  get_pybind_include(user=False)],
                    language='c++',
