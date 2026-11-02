From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mojo-bin: 1.0.0 -> 1.2.0
Date: Mon, 02 Nov 2026 07:33:11 +0000
Message-ID: <582121.patch.c2f94e821b38@nixpkgs.nixlore.dev>
In-Reply-To: <582121@nixpkgs.nixlore.dev>
References: <582121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582121/commits/c2f94e821b38e69f4807588943397f5135b3a643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mojo-bin/sources.json | 66 +++++++++++++--------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/mo/mojo-bin/sources.json b/pkgs/by-name/mo/mojo-bin/sources.json
index 939cd4608231..2d6d0c6820e4 100644
--- a/pkgs/by-name/mo/mojo-bin/sources.json
+++ b/pkgs/by-name/mo/mojo-bin/sources.json
@@ -1,74 +1,74 @@
 {
-  "version": "1.0.0",
-  "mblackVersion": "26.5.0",
-  "maxVersion": "26.5.0",
+  "version": "1.2.0",
+  "mblackVersion": "26.7.0",
+  "maxVersion": "26.7.0",
   "common": {
     "maxMojoLibs": {
-      "url": "https://files.pythonhosted.org/packages/57/ea/e942472029ecd8058a790663ddaaab3ec4f06c4438da52031dd59fdd18d4/max_mojo_libs-26.5.0-py3-none-any.whl",
-      "hash": "sha256-Vo9cFsQodq59/hkSB5UwDp1NVhgBuI1AOb0NCaQGbnQ="
+      "url": "https://files.pythonhosted.org/packages/17/90/0ba44cb7ea447591858118bb9a96a0c036ac5013d86e4bd8383f0940616a/max_mojo_libs-26.7.0-py3-none-any.whl",
+      "hash": "sha256-ye6u8BoZVluEZ9qca3zVf6eHdZzllUFAsOAx0JXGMLk="
     },
     "mojoCompilerMojoLibs": {
-      "url": "https://files.pythonhosted.org/packages/54/99/ea401ff1db56a4af8607283b95627e01b986fc67f510715b07f100118105/mojo_compiler_mojo_libs-1.0.0-py3-none-any.whl",
-      "hash": "sha256-IKkuN+y9GeLbsaUlYSqN5MnyZvVTbe9VxeKweGMg6LM="
+      "url": "https://files.pythonhosted.org/packages/3d/bb/9602cbee467102584721c700dda8033af67c3888c6c8edb6f66275c1df74/mojo_compiler_mojo_libs-1.2.0-py3-none-any.whl",
+      "hash": "sha256-PWMffnmMEdACnEqJLrrh9XQnUfrAxSavdLRaiuB8Oss="
     },
     "mblack": {
-      "url": "https://files.pythonhosted.org/packages/f0/36/8147d0627cde9043557f7906eabe64ff6295ec910dade5251e5703f0f6d9/mblack-26.5.0-py3-none-any.whl",
-      "hash": "sha256-ByswRkbCd5eeah0ZsIbvImu3OBgQkC6XXPHDiG0deIM="
+      "url": "https://files.pythonhosted.org/packages/d7/d5/bfd1a8bcc198cc209be3602bde68f4bbe60cedaf52c616724553373b6850/mblack-26.7.0-py3-none-any.whl",
+      "hash": "sha256-p9zzzxqEObrND8aS63V4O4/TFfz9UmDg906OW6d+UTM="
     }
   },
   "systems": {
     "x86_64-linux": {
       "maxCore": {
-        "url": "https://files.pythonhosted.org/packages/6b/10/c6d6e504cf5a89861691f0efd4e7f281291d90fd16ac767cd4a0ae1148bf/max_core-26.5.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-z6r/f13ZWPrC3oG7TES/sBaEKL3UtA+J5ArPalR0tEg="
+        "url": "https://files.pythonhosted.org/packages/9e/c1/f39fe791b6fbb3cadaee5e7724dbfeb0a77ce93ff9e72c7910721388194b/max_core-26.7.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-Wb1MlbDkGuHwBvZatuYnBBO4Smc7n/x/toSer2fEEZo="
       },
       "mojo": {
-        "url": "https://files.pythonhosted.org/packages/c4/89/326637e71282288e7d3a8ef2990dbf9fbfb07c1b3d21b836ffe2ee3111a9/mojo-1.0.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-cl1rfymlozNOPCJfNfK3Cf1GFRoKMaLCJzixk338g9k="
+        "url": "https://files.pythonhosted.org/packages/32/d2/e44568aa7d49ef8bd160933d668d78bb8f072efd73ce58c4a180067e8b39/mojo-1.2.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-kuIccJBy4UQ7gXCWNVg8YuF8GzLjTw5qieXotH+TUvk="
       },
       "mojoCompiler": {
-        "url": "https://files.pythonhosted.org/packages/f0/5f/f38fefe327d1c81e28def69c4a52ae4f75e389cb6e613a2c04ca8d68d582/mojo_compiler-1.0.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-6eYPljjmnKD0vnKSRoUj/JihQ/WNv5Ak9g7Wi4dKhn4="
+        "url": "https://files.pythonhosted.org/packages/54/8b/2758e8a2207793613d386f41e36f2bfd28837b157a659518c7b7474f7eb3/mojo_compiler-1.2.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-PuNKOybGzMqpUjoOjbj2e+qVRJfXgtl8nmHDxOy9rHs="
       },
       "mojoLldbLibs": {
-        "url": "https://files.pythonhosted.org/packages/12/a0/8280a1869d017102d50e0dcf1962e0bc59834f8fe07b435e1a575bb5c923/mojo_lldb_libs-1.0.0-py3-none-manylinux_2_34_x86_64.whl",
-        "hash": "sha256-3hUch/P7TRhKhec16uBb9D+anetMuPKwfPa1nLdp2T8="
+        "url": "https://files.pythonhosted.org/packages/39/79/320ed56b180e553f04329e0b94dffe9dbfed79c0439f5824fcac9d56fe6c/mojo_lldb_libs-1.2.0-py3-none-manylinux_2_34_x86_64.whl",
+        "hash": "sha256-Jbnxhu755Q0NMxsulmaw1VDNJ39iIjl5vQJaj4uQ78o="
       }
     },
     "aarch64-linux": {
       "maxCore": {
-        "url": "https://files.pythonhosted.org/packages/5a/53/51e6ff16f19c9d7181e5ef338ed3ae76f13ae102c62fbe573d6866c7227f/max_core-26.5.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-JDimNC0OpwQG4kg07tkzXq48AVTUD9t+FKrm8ZCRXhY="
+        "url": "https://files.pythonhosted.org/packages/9d/1b/a67463c6d75fdf63b23b13df1fb2ba643a02b7c6974554b5d09a6dac13da/max_core-26.7.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-9KTJVRxA4abOzOLW6XrvUpheetgBcPNCcyzVWUlG0PI="
       },
       "mojo": {
-        "url": "https://files.pythonhosted.org/packages/31/e3/d429fb53aa018e592dc378def8a92c67d0978078c8c30d089019195a285f/mojo-1.0.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-ptsYsoRuxId8XNQ6Lc4VVkAFINwNRFDci0cD2rVp6aI="
+        "url": "https://files.pythonhosted.org/packages/83/82/8e6119c6f7f84fa6b45f09fc053bcdf461f238c9def78b35b63591fa847e/mojo-1.2.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-y1SUL9mb40bvJzzJvq5faSxYGV3L43mFlrLnNo1PcZw="
       },
       "mojoCompiler": {
-        "url": "https://files.pythonhosted.org/packages/a5/f9/cbfe2bf947d0926ad57599513d898f1e02ee0c60af1253b779ecaa810235/mojo_compiler-1.0.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-OuPrDFiolW9ULjJPc2hm3wri+fh16KJ5y+6pYexOnug="
+        "url": "https://files.pythonhosted.org/packages/62/c6/c716f593f140abf9cf40dd44a1b6a4745ead22cd3fd03cc856b024e6c799/mojo_compiler-1.2.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-ctb4MhpQE2lFWYq0uYdOmYC9AxA7+TVFREtESJGeSMk="
       },
       "mojoLldbLibs": {
-        "url": "https://files.pythonhosted.org/packages/38/e1/a7c6c73c875f5692587beda9ca68773bae069d60b1c79d9fffd8a2840f4d/mojo_lldb_libs-1.0.0-py3-none-manylinux_2_34_aarch64.whl",
-        "hash": "sha256-frHyBIKfAx/ajMnuTn9GHxyj3fHI+1Cavy628Cyd5PU="
+        "url": "https://files.pythonhosted.org/packages/ab/d2/b3c38e08d887d35142d3b4a437b97c8006f107f38c131550be3ba43ea435/mojo_lldb_libs-1.2.0-py3-none-manylinux_2_34_aarch64.whl",
+        "hash": "sha256-lo1ajgTdGMNTsLqPphweNK55hunM2ILtqM2RRz4a6Rw="
       }
     },
     "aarch64-darwin": {
       "maxCore": {
-        "url": "https://files.pythonhosted.org/packages/bc/dd/cc7598a6fe1c8ac924f65c4346619a06fe883a7052df69b752b414208ce2/max_core-26.5.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-v1ucV6wBu4rbRri2O5jHV3yho6hwsmdoahqiFCMElsk="
+        "url": "https://files.pythonhosted.org/packages/13/ba/d732958bca0ea0d8e29fbaa36e2b73fe450baf464b8fe4815cb7df731a42/max_core-26.7.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-QbJjRXtSfrlqXGm5yEVjfRabeCHHGDfoLcu5soFmgSM="
       },
       "mojo": {
-        "url": "https://files.pythonhosted.org/packages/e1/f0/80f6d88e19c038b2ef251b137379663a61227d6918602d8d3f702121b7cf/mojo-1.0.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-aUE/7pbf1DxJVazlbkuw+JQBCY2vYVOKVjyCVxvJ2YQ="
+        "url": "https://files.pythonhosted.org/packages/d0/64/6889babfad953d22620594064651fe8165ddb0074ba5a901d1bea1d059dd/mojo-1.2.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-6QvNDjofatUwbWrxvTprvNhJ3f0GxmVSpEQGgr9vcDo="
       },
       "mojoCompiler": {
-        "url": "https://files.pythonhosted.org/packages/60/59/c11cf3129d4bc77b1604ac3a84bee51ee1a7cd8a3a8fa25c14528f4bd51e/mojo_compiler-1.0.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-UHfuJ8Dfu98TihHsEoOLDT8QFIqHTPlQQMnKIzKuJiI="
+        "url": "https://files.pythonhosted.org/packages/d6/0c/df22d1807e2bddebd992caee411e6cbe0c5d41834e36bff883f4a7d95fc3/mojo_compiler-1.2.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-vBd32bPPRSLuITzIOHaxlVSZrsKqjdinXOR38M0iepA="
       },
       "mojoLldbLibs": {
-        "url": "https://files.pythonhosted.org/packages/ee/2c/b862539eb138fdbb934321f11fe13d67ceb0d8bebcc8351bc88b0ca4f8c2/mojo_lldb_libs-1.0.0-py3-none-macosx_13_0_arm64.whl",
-        "hash": "sha256-uPQXw8LGQFjBwRRnCGwuZEZKvNkdupOMZZtJ2UzHXFs="
+        "url": "https://files.pythonhosted.org/packages/a1/ee/f40b38b0638d15371181e011b812d26d53877fd2dfd49ad687fc66ec3ac5/mojo_lldb_libs-1.2.0-py3-none-macosx_13_0_arm64.whl",
+        "hash": "sha256-3CkOflbVYNnWclou7HZIz2mysVvF0l88mijVskQdEWA="
       }
     }
   }
