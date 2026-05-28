From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages_13_2: 13.2.0 -> 13.2.1
Date: Thu, 28 May 2026 07:34:56 +0000
Message-ID: <525132.patch.d5bbc589f27e@nixpkgs.nixlore.dev>
In-Reply-To: <525132@nixpkgs.nixlore.dev>
References: <525132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525132/commits/d5bbc589f27e05d65e443bf1ff22f80777dd81e1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://docs.nvidia.com/cuda/archive/13.2.1/cuda-toolkit-release-notes/index.html
---
 .../manifests/cuda/redistrib_13.2.0.json      | 1122 -----------------
 .../manifests/cuda/redistrib_13.2.1.json      | 1122 +++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |    2 +-
 3 files changed, 1123 insertions(+), 1123 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.0.json
deleted file mode 100644
index 0e8a7873ddf5..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.0.json
+++ /dev/null
@@ -1,1122 +0,0 @@
-{
-    "release_date": "2026-03-09",
-    "release_label": "13.2.0",
-    "release_product": "cuda",
-    "collectx_bringup": {
-        "name": "UFM telemetry CollectX Bringup",
-        "license": "NVIDIA Proprietary",
-        "license_path": "collectx_bringup/LICENSE.txt",
-        "version": "1.22.1",
-        "linux-x86_64": {
-            "relative_path": "collectx_bringup/linux-x86_64/collectx_bringup-linux-x86_64-1.22.1-archive.tar.xz",
-            "sha256": "ba1676715cc32ddf9695e1e59fe283c0489a9a18f6a0bfdd1b0104631766a1ca",
-            "md5": "e480e74d2ca1ec226c1f15f47d0fac30",
-            "size": "142950700"
-        },
-        "linux-sbsa": {
-            "relative_path": "collectx_bringup/linux-sbsa/collectx_bringup-linux-sbsa-1.22.1-archive.tar.xz",
-            "sha256": "8f7dd62d0adf8dfd0543aa82c1859f161fea23e8d5bb5b4b2bcc698508329a22",
-            "md5": "5e44cf49922aec1937414c0f54b2e491",
-            "size": "125513356"
-        }
-    },
-    "cuda_cccl": {
-        "name": "CXX Core Compute Libraries",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cccl/LICENSE.txt",
-        "version": "13.2.27",
-        "linux-x86_64": {
-            "relative_path": "cuda_cccl/linux-x86_64/cuda_cccl-linux-x86_64-13.2.27-archive.tar.xz",
-            "sha256": "56e1bafb29faa87375b0484814870046530b88c0a421909096892f027ec1927b",
-            "md5": "a9a8728c5ee4d154d39668b4c41d6de7",
-            "size": "1218316"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cccl/linux-sbsa/cuda_cccl-linux-sbsa-13.2.27-archive.tar.xz",
-            "sha256": "1587f83b92aef54414cd118723ec1e4c118e14c70ac7779e13caa941f8030faf",
-            "md5": "dd29400603c88c1daee7fabc60dc328c",
-            "size": "1217632"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cccl/windows-x86_64/cuda_cccl-windows-x86_64-13.2.27-archive.zip",
-            "sha256": "fb61bbca384ea9e5722f3b77cfdd635c916f33593d187562510ce14831aa629a",
-            "md5": "2b49b54b3e59f45ed3a7b7cae4898a9e",
-            "size": "3519546"
-        }
-    },
-    "cuda_compat": {
-        "name": "CUDA Forward Compatability",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_compat/LICENSE.txt",
-        "version": "595.45.04",
-        "linux-x86_64": {
-            "cuda13.2": {
-                "relative_path": "cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-595.45.04_cuda13.2-archive.tar.xz",
-                "sha256": "f1a9cfd13396d78ddef6dfe5fa6fdeb783a66fa1f4c36494ae2fa7fd9caa9fda",
-                "md5": "224dc3f3221f43a94ff2ef71520186d5",
-                "size": "96377876"
-            }
-        },
-        "cuda_variant": [
-            "13.2"
-        ],
-        "linux-sbsa": {
-            "cuda13.2": {
-                "relative_path": "cuda_compat/linux-sbsa/cuda_compat-linux-sbsa-595.45.04_cuda13.2-archive.tar.xz",
-                "sha256": "03f561d067b60cb64cad3dfac4b9c5e284a14815d1158aa732eb156cc658abbd",
-                "md5": "0ad86c3ff9ad51ed843b6de274b8a0fb",
-                "size": "87904776"
-            }
-        }
-    },
-    "cuda_compat_orin": {
-        "name": "CUDA compat orin L4T",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_compat_orin/LICENSE.txt",
-        "version": "13.2.44290101",
-        "linux-sbsa": {
-            "relative_path": "cuda_compat_orin/linux-sbsa/cuda_compat_orin-linux-sbsa-13.2.44290101-archive.tar.xz",
-            "sha256": "b0ec7b8bead478f3e9a7cbb1bab8b15742778fe51bd9b32f51544903a74111f9",
-            "md5": "662e7c5e1ac8a9312dd475edef29af10",
-            "size": "82041612"
-        }
-    },
-    "cuda_crt": {
-        "name": "CUDA CRT",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_crt/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_crt/linux-x86_64/cuda_crt-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "fbc31fed55b7255591f3a19f575ca078827f5e6757d317d009f7ec1e69fcde4b",
-            "md5": "57871f7a05d542f5248a2fc344815d4c",
-            "size": "80208"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_crt/linux-sbsa/cuda_crt-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "04f8fd03bc5a99507f5d531cc65452881c8949311bc5cc87bc1fe05a7607fd9e",
-            "md5": "5d478c87ac176bb90a88bc4c1290cde0",
-            "size": "80396"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_crt/windows-x86_64/cuda_crt-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "02892bd6bc7ec832c5fc6fc794491803166ee8455bd87d52976c4b195b76c8e7",
-            "md5": "9e000692b6f2a6e1b1f09901680fd238",
-            "size": "139371"
-        }
-    },
-    "cuda_ctadvisor": {
-        "name": "ctadvisor",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_ctadvisor/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_ctadvisor/linux-x86_64/cuda_ctadvisor-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "fdf36a3f7004f376c93c046c5c6eddd32a4a1fcec6116efa9b8199737dca6649",
-            "md5": "2b7650ed12d787f32521705f930141ce",
-            "size": "784844"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_ctadvisor/linux-sbsa/cuda_ctadvisor-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "6c1e2f1841ac2cfc7c9a2cfeb2ca046fbee4e3b9105aa0e96133f50ad38a536d",
-            "md5": "2c99fd1c7c246b9a74cc4a5cedc86e76",
-            "size": "697768"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_ctadvisor/windows-x86_64/cuda_ctadvisor-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "671f8325cb91d57e047a2e533bb721c830fe9160b98cc77330b5529daf5ec2d2",
-            "md5": "3d387ea9ba09cf043f84dc6f4d6da776",
-            "size": "863781"
-        }
-    },
-    "cuda_cudart": {
-        "name": "CUDA Runtime (cudart)",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cudart/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_cudart/linux-x86_64/cuda_cudart-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "539edc1056e44d319f2112e9971c6415d78d4dde04b3f6ffbd20ec808e718526",
-            "md5": "ce53ad7ecfc0917464234bd7ac60e1b7",
-            "size": "1539216"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cudart/linux-sbsa/cuda_cudart-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "379363621c59c8d6faeea2f7a527eae91fc7db8cb2121cb42fe7972a48462f67",
-            "md5": "0963599547114eb390eafe3669047699",
-            "size": "1548520"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cudart/windows-x86_64/cuda_cudart-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "906b430b53e6396f7cbaa6874fbe7f9307a184e830b119a4ad3f58dc6e0165c6",
-            "md5": "ae8143c490680734aecf4a44175452d5",
-            "size": "3092970"
-        }
-    },
-    "cuda_culibos": {
-        "name": "CUDA MATH Library (cuda culibos)",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_culibos/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_culibos/linux-x86_64/cuda_culibos-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "dece3cdb7954d276e07eb23bee882a24627f431654cdeeef2bcee2d22669d93c",
-            "md5": "61603daa77472d562d055c93260bc48a",
-            "size": "21452"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_culibos/linux-sbsa/cuda_culibos-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "35244c4d90e5b1aa48fb98d655f6dfa3f9e4f7d0ac220266ebf85c0928a7524b",
-            "md5": "bf0d0ca0f1246910976137eddf62dc2f",
-            "size": "21504"
-        }
-    },
-    "cuda_cuobjdump": {
-        "name": "cuobjdump",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cuobjdump/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_cuobjdump/linux-x86_64/cuda_cuobjdump-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "f0fb475dfc5b08a0e77cdcd05e7ea15402756ad8418898f4e93ada8b19661271",
-            "md5": "3e5735911e89fa182701ebd8e65518d7",
-            "size": "275444"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cuobjdump/linux-sbsa/cuda_cuobjdump-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "ee308d1e61e7c753d3c2912e0c49fae7e5c2ef5e6be3c8a2ea705b5c673df923",
-            "md5": "6598e52ae2ef6d082a5f60c9c53c87b7",
-            "size": "261976"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cuobjdump/windows-x86_64/cuda_cuobjdump-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "85df7d24fa3dc534be028b655d77ec778f854eb3d9cef82b004bea65fe320976",
-            "md5": "bd1fc448b26bebc11a204975a55ac330",
-            "size": "6190067"
-        }
-    },
-    "cuda_cupti": {
-        "name": "CUPTI",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cupti/LICENSE.txt",
-        "version": "13.2.23",
-        "linux-x86_64": {
-            "relative_path": "cuda_cupti/linux-x86_64/cuda_cupti-linux-x86_64-13.2.23-archive.tar.xz",
-            "sha256": "799135f851e633ca9f921fe0265f27c55f8bd2a648b86f74df1f5c6367b300fa",
-            "md5": "c6101c5e7fcf9b9cc36fda4f1708e691",
-            "size": "16972140"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cupti/linux-sbsa/cuda_cupti-linux-sbsa-13.2.23-archive.tar.xz",
-            "sha256": "e8dea1048d38577fce8ad0abdd1e9797cdde0ec2b2dbbdcacc5ba1d53e66c8b7",
-            "md5": "e50237d06f6fb3c4024550a594d63ba1",
-            "size": "13476304"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cupti/windows-x86_64/cuda_cupti-windows-x86_64-13.2.23-archive.zip",
-            "sha256": "3807239e0e19e096decb66a04d6e55f4ecf3b6641f874f891c40a5cd6b1aada3",
-            "md5": "9e7e4c25671c814d77c7205ed70106a0",
-            "size": "13886800"
-        }
-    },
-    "cuda_cuxxfilt": {
-        "name": "CUDA cuxxfilt (demangler)",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cuxxfilt/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_cuxxfilt/linux-x86_64/cuda_cuxxfilt-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "ddffd73117e125808b9011998668e32d4c2f355f04a9a7c49433ec4a054d836d",
-            "md5": "0f0187eaedfb818d65278b81ff406f28",
-            "size": "56484"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cuxxfilt/linux-sbsa/cuda_cuxxfilt-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "0055d0cf0cec1ed616dea72a08e8a471242f59ba8ffdfd3079f6d60932155b68",
-            "md5": "368311441e13719cd4771eeed4487b41",
-            "size": "53040"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cuxxfilt/windows-x86_64/cuda_cuxxfilt-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "ace117bcf79bf0c78d37f886052c1705972a0ea113535e519e7a9d4361d8fa70",
-            "md5": "dffa77728565a3436ba619a6a721a306",
-            "size": "187606"
-        }
-    },
-    "cuda_documentation": {
-        "name": "CUDA Documentation",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_documentation/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_documentation/linux-x86_64/cuda_documentation-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "29efc3ca37a5f80f692fc5bc34d4feae3e730d45cb7a95fb23cc31ffbd96923d",
-            "md5": "fef0d3f8246379a74f4c9d9d5b801a82",
-            "size": "68184"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_documentation/linux-sbsa/cuda_documentation-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "e5e39ea4385efcdda8266768d74984c6e00fae75784c83a3c47889c244750635",
-            "md5": "c739c5318f3166439269dd2c4f768329",
-            "size": "68004"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_documentation/windows-x86_64/cuda_documentation-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "3fab9f33bdc8a1fce46d7a71ae2b44b8170f3d383258dfb54aac0069db1b47c3",
-            "md5": "44b78ffc393a0aa2840bb5d371ce1713",
-            "size": "108118"
-        }
-    },
-    "cuda_gdb": {
-        "name": "CUDA GDB",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_gdb/LICENSE.txt",
-        "version": "13.2.20",
-        "linux-x86_64": {
-            "relative_path": "cuda_gdb/linux-x86_64/cuda_gdb-linux-x86_64-13.2.20-archive.tar.xz",
-            "sha256": "a797e2c952d4e84cbab50656ab0a15954f706b4e24b79523974aaf81a4be8598",
-            "md5": "3a09b83d3a0a9ce22d625bcd9912d553",
-            "size": "94415552"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_gdb/linux-sbsa/cuda_gdb-linux-sbsa-13.2.20-archive.tar.xz",
-            "sha256": "40f18e4242f233145a914b11bc0b954a838e88de5add19cf2f414d2891a795e2",
-            "md5": "6b7b8006cd1dd8a85de3f254247cd2d4",
-            "size": "92156288"
-        }
-    },
-    "cuda_nsight": {
-        "name": "Nsight Eclipse Edition Plugin",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nsight/LICENSE.txt",
-        "version": "13.2.20",
-        "linux-x86_64": {
-            "relative_path": "cuda_nsight/linux-x86_64/cuda_nsight-linux-x86_64-13.2.20-archive.tar.xz",
-            "sha256": "acb4aade9b413674531fe68191b451fb626f4bd8f6cd1e30d3a4faccd3dfb51d",
-            "md5": "5a6775c4960e22e900cca779ee7fafca",
-            "size": "118692456"
-        }
-    },
-    "cuda_nvcc": {
-        "name": "CUDA NVCC",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvcc/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "706b996fefc59dc8d64d317fdf48d0aa84c4ae004eff43009dd918f40c5cc66a",
-            "md5": "c7fcc2ef51af6eb88b765847043497bf",
-            "size": "31097904"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvcc/linux-sbsa/cuda_nvcc-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "28d201ffc46627abd919d623d85e721f33c92cf02749e023cd66d6fa0f1206a7",
-            "md5": "2cb20a022ea2cb776cda5c5832d8a80c",
-            "size": "26694012"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvcc/windows-x86_64/cuda_nvcc-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "a6bacac79adb923e310eb39f2b86d4d9e756c896d035dfead50c69403eca4661",
-            "md5": "937e455209ee26371d1f84a76dcaf178",
-            "size": "31259959"
-        }
-    },
-    "cuda_nvdisasm": {
-        "name": "CUDA nvdisasm",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvdisasm/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvdisasm/linux-x86_64/cuda_nvdisasm-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "0eff70c711a579efa95e141d6e7476a0c041dfb9976a545afca20b555a9fb4a4",
-            "md5": "54922ec4fc2f1f0fe53f4e0f5d1e8cd3",
-            "size": "4282196"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvdisasm/linux-sbsa/cuda_nvdisasm-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "7cd36ae5da16c23737b533de4e65d61cca39ca384d18859f5a49f181381dc269",
-            "md5": "3ecd006dccc3d990e14ce9cf5b9c6bc8",
-            "size": "4220684"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvdisasm/windows-x86_64/cuda_nvdisasm-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "6d0e586686edf08164d1ef4b1af0defb9b65fc3dc27c19dec226b7e50a3c7a13",
-            "md5": "528fb4b112d7f133d02fd0c4f5712702",
-            "size": "4623546"
-        }
-    },
-    "cuda_nvml_dev": {
-        "name": "CUDA NVML Headers",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvml_dev/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvml_dev/linux-x86_64/cuda_nvml_dev-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "aa6f169825e5f5abe4ef69379a01a12fe85208c7f206eb2a1677a1bcaef00059",
-            "md5": "082a5fb777e3ed40195a337a5706f1b5",
-            "size": "146228"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvml_dev/linux-sbsa/cuda_nvml_dev-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "8f773f39e38e50f8102eeecd9dabbf958ecca6733ff8b34b21e42207c8f690a2",
-            "md5": "e0a472a2d8bad7d1e629ef83c73c9f36",
-            "size": "148428"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvml_dev/windows-x86_64/cuda_nvml_dev-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "9330874f32cf8238deb1f71835642d95c57477bd040a0aef4e1d16efa4f0a977",
-            "md5": "31fc5f31d5d04dd37681735bf9edae02",
-            "size": "169966"
-        }
-    },
-    "cuda_nvprune": {
-        "name": "CUDA nvprune",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvprune/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvprune/linux-x86_64/cuda_nvprune-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "5e7d71f3ee9baa9f0e1b6b72e88fa09e2e63722ed68cc870344f21ddeb28da81",
-            "md5": "ec14143bc2eb697884587f68a3e7336e",
-            "size": "523392"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvprune/linux-sbsa/cuda_nvprune-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "dfcbd98dc57c921616ed1fa56b21d4ac8e934a27c1ebb29fd462b29483b3a4e8",
-            "md5": "2d6c725d6a40b609ccb8bd6882623a98",
-            "size": "479528"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvprune/windows-x86_64/cuda_nvprune-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "41a093d0e5dbcc6356f7d8166e8f1407b6ebccdce19f6bdc4bc4ed2a2c5668d5",
-            "md5": "5372f69966d3f2c75e6026ade1c3a4a7",
-            "size": "2884341"
-        }
-    },
-    "cuda_nvrtc": {
-        "name": "CUDA NVRTC",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvrtc/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvrtc/linux-x86_64/cuda_nvrtc-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "5a1897196b0276a82969db61ff4b3cd8d91fcf354f616945ed927f7224485083",
-            "md5": "ea9138399db96842ae1109e05ce96c4d",
-            "size": "60925084"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvrtc/linux-sbsa/cuda_nvrtc-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "fae41bccac873951144119e94ab2ebd50d188d382129110eecb382c8fdefbabf",
-            "md5": "b6957398f45e701cee6264ceb394d030",
-            "size": "55913404"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvrtc/windows-x86_64/cuda_nvrtc-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "e85d74221e685fd12040b129eb0f91055b34f9149651cf5259079e21ba690897",
-            "md5": "611f4e09bcf444103ca05f21a36f5220",
-            "size": "288205206"
-        }
-    },
-    "cuda_nvtx": {
-        "name": "CUDA NVTX",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvtx/LICENSE.txt",
-        "version": "13.2.20",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvtx/linux-x86_64/cuda_nvtx-linux-x86_64-13.2.20-archive.tar.xz",
-            "sha256": "db1adf4e636ec3cd9a7723a6d546ec0bc38293deb02fa0956a253d1a05e27eda",
-            "md5": "332c214bd7e27906a1047d4c24b2f814",
-            "size": "97672"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvtx/linux-sbsa/cuda_nvtx-linux-sbsa-13.2.20-archive.tar.xz",
-            "sha256": "1cef2a7c82abdd6bc0148a8c5064f424146b9d842219f0a3d462563ea51c68cf",
-            "md5": "b748948a988a51fefbd93021b14ffb14",
-            "size": "98108"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvtx/windows-x86_64/cuda_nvtx-windows-x86_64-13.2.20-archive.zip",
-            "sha256": "44d428e710084bd304d38f0f285db776b5d126bacbe577121f43bd19d0161893",
-            "md5": "9701c6c6a21aa6b124f84b3b8f3689fb",
-            "size": "152482"
-        }
-    },
-    "cuda_opencl": {
-        "name": "CUDA OpenCL",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_opencl/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_opencl/linux-x86_64/cuda_opencl-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "2d939c2edf0edc138b3962b2a92793257d723c25cfbe97dfad5b9ad56e2d5868",
-            "md5": "283c3afacc4b26bdb5e556f0629b9ba4",
-            "size": "95176"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_opencl/windows-x86_64/cuda_opencl-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "d764930118105351469747f2f654da72ad7cad38b36a3610eb5bd53311e183f4",
-            "md5": "05bf3a5369d6d9b12207d323af82b306",
-            "size": "140994"
-        }
-    },
-    "cuda_profiler_api": {
-        "name": "CUDA Profiler API",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_profiler_api/LICENSE.txt",
-        "version": "13.2.20",
-        "linux-x86_64": {
-            "relative_path": "cuda_profiler_api/linux-x86_64/cuda_profiler_api-linux-x86_64-13.2.20-archive.tar.xz",
-            "sha256": "8cfe5c45cd15e0fae00118fc0887938c0c99de7b33f269e783ddc10f35b17e1a",
-            "md5": "561f4c60abc5713d8bbeeff56967a620",
-            "size": "17056"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_profiler_api/linux-sbsa/cuda_profiler_api-linux-sbsa-13.2.20-archive.tar.xz",
-            "sha256": "6cc179f6cc49eb48c944e41d630168c0c9a6ffba8c9bc7612c0d3172e8256b61",
-            "md5": "95f676fac4582edc43a69d794c422dc9",
-            "size": "17044"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_profiler_api/windows-x86_64/cuda_profiler_api-windows-x86_64-13.2.20-archive.zip",
-            "sha256": "21c04e6fb6e7b13ece2f13c209e3f51820a2adc9d36d38bcc250a813d3e7387e",
-            "md5": "690f8cd3eab9505911e3c74700bf84a8",
-            "size": "21183"
-        }
-    },
-    "cuda_sandbox_dev": {
-        "name": "CUDA nvsandboxutils Headers",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_sandbox_dev/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_sandbox_dev/linux-x86_64/cuda_sandbox_dev-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "f76bc19516cc93f12eec3584f9da2fec4ab46801c39935e8e04637595afc3d2c",
-            "md5": "b46e6d47a1fe3726c7a24e2fbadb83e0",
-            "size": "30268"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_sandbox_dev/linux-sbsa/cuda_sandbox_dev-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "fe11ae9e167defe9a952665eb4a6e87d297dda3155c8701d747dbb4f2ac10898",
-            "md5": "2d33b6b5808b07506e5907a80268a8ab",
-            "size": "30860"
-        }
-    },
-    "cuda_sanitizer_api": {
-        "name": "CUDA Compute Sanitizer API",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_sanitizer_api/LICENSE.txt",
-        "version": "13.2.23",
-        "linux-x86_64": {
-            "relative_path": "cuda_sanitizer_api/linux-x86_64/cuda_sanitizer_api-linux-x86_64-13.2.23-archive.tar.xz",
-            "sha256": "cd283331a133e19dd974f7b472c3f5970289b065bbf69c92924189387eefa34a",
-            "md5": "a799a8c413f859b36ec0db45caeffd04",
-            "size": "10385500"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_sanitizer_api/linux-sbsa/cuda_sanitizer_api-linux-sbsa-13.2.23-archive.tar.xz",
-            "sha256": "612280e260d8d1e7846c1990dd16080f8d7247cc629434483ac2f4c086f95c12",
-            "md5": "a62545d5931ee31d5648dc06ba948883",
-            "size": "7414888"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_sanitizer_api/windows-x86_64/cuda_sanitizer_api-windows-x86_64-13.2.23-archive.zip",
-            "sha256": "6e72ae25bc47b058b0f77b046e7cfa414349dd27bf1d355bbb4d27155d2a172c",
-            "md5": "80109b905aae0d4076402477ebaf5aea",
-            "size": "10542331"
-        }
-    },
-    "cuda_tileiras": {
-        "name": "CUDA TileIR",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_tileiras/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "cuda_tileiras/linux-x86_64/cuda_tileiras-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "76cbbcc4458b6175878c3a1168521ca9ce36263e7e450ff8a1d1988e5b0bf792",
-            "md5": "990ae3f4749c90ca423dcf97aa70f370",
-            "size": "26094256"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_tileiras/linux-sbsa/cuda_tileiras-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "465576e0b49f1e940af28686e295c043f11fb26c2b40bb0f15f8b2e2e4486924",
-            "md5": "7c0e7fefa6be28b924cf701a4df05e5b",
-            "size": "23734696"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_tileiras/windows-x86_64/cuda_tileiras-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "30321f82df0213ee6d0e1d81d66a13f811d45b80fdc11908526203f16db982cc",
-            "md5": "5a1e0f8cc6ed5d0636bbd80c36ff8249",
-            "size": "28619268"
-        }
-    },
-    "driver_assistant": {
-        "name": "NVIDIA Driver Assistant",
-        "license": "MIT",
-        "license_path": "driver_assistant/LICENSE.txt",
-        "version": "0.43.45.04",
-        "linux-all": {
-            "relative_path": "driver_assistant/source/driver_assistant-0.43.45.04-archive.tar.xz",
-            "sha256": "1c9b44df09959cf1fb7ed102c27aecf62ca95abcfbe88383b8b4f8364391f7c9",
-            "md5": "6358768029b1faf79eeace1964912c34",
-            "size": "39544"
-        }
-    },
-    "fabricmanager": {
-        "name": "NVIDIA Fabric Manager",
-        "license": "NVIDIA Driver",
-        "license_path": "fabricmanager/LICENSE.txt",
-        "version": "595.45.04",
-        "linux-x86_64": {
-            "relative_path": "fabricmanager/linux-x86_64/fabricmanager-linux-x86_64-595.45.04-archive.tar.xz",
-            "sha256": "9c480b46232a4537dce5d99b8bd11dba8bb821797e5b4146c7784cbed8562b2d",
-            "md5": "789792391125b63dfe9c97211a22f7df",
-            "size": "8763096"
-        },
-        "linux-sbsa": {
-            "relative_path": "fabricmanager/linux-sbsa/fabricmanager-linux-sbsa-595.45.04-archive.tar.xz",
-            "sha256": "5426975acf1ff4c3a5acf5e8aff9e2926de4659fd6c67bf20be78e54b762ef8a",
-            "md5": "a7f465a77132b7f6bcc713199a916607",
-            "size": "7962584"
-        }
-    },
-    "imex": {
-        "name": "NVIDIA IMEX",
-        "license": "NVIDIA Driver",
-        "license_path": "imex/LICENSE.txt",
-        "version": "595.45.04",
-        "linux-x86_64": {
-            "relative_path": "imex/linux-x86_64/imex-linux-x86_64-595.45.04-archive.tar.xz",
-            "sha256": "4001d4d0f1ffaa60eaa3f93a612196256e6554e195b73115648ba201dcaf9b31",
-            "md5": "b8a0aa2bbc922168a306b1599740d51a",
-            "size": "7773808"
-        },
-        "linux-sbsa": {
-            "relative_path": "imex/linux-sbsa/imex-linux-sbsa-595.45.04-archive.tar.xz",
-            "sha256": "408691cf4ef5736c11ed9eafc4d8cf299b6b723eeeeda94e218388d92e9bd640",
-            "md5": "f2b5f14f368e724feaa085e0d1f8fe81",
-            "size": "7216196"
-        }
-    },
-    "libcublas": {
-        "name": "CUDA cuBLAS",
-        "license": "CUDA Toolkit",
-        "license_path": "libcublas/LICENSE.txt",
-        "version": "13.3.0.5",
-        "linux-x86_64": {
-            "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.3.0.5-archive.tar.xz",
-            "sha256": "9f3c23d55b098d9159c435db59f228df79493152a778d4d367e7d60470d8c64b",
-            "md5": "c18955b259a6f43f3288c3725c2a6ed5",
-            "size": "802589036"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.3.0.5-archive.tar.xz",
-            "sha256": "edadce2ec8d997ffb08f5a1c4ee6b1d14a2c883f2aa11e1d3208b4f077d9225f",
-            "md5": "483cdbc4129b2d9a6bc080c283e37fd1",
-            "size": "1009844436"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcublas/windows-x86_64/libcublas-windows-x86_64-13.3.0.5-archive.zip",
-            "sha256": "438a88f07af3721eda15ed1f4d2b957ea810e29061b2a6292837f35520dbd212",
-            "md5": "859f612bd45bd31e0984faaff2211c27",
-            "size": "387053964"
-        }
-    },
-    "libcudla": {
-        "name": "cuDLA",
-        "license": "CUDA Toolkit",
-        "license_path": "libcudla/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-sbsa": {
-            "relative_path": "libcudla/linux-sbsa/libcudla-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "5118b776567bb246d42730b489ec4b7906abf87569f0fafb0ab97c7cbe635bf5",
-            "md5": "875534a389d986c3a9425eff1ca05d73",
-            "size": "41944"
-        }
-    },
-    "libcufft": {
-        "name": "CUDA cuFFT",
-        "license": "CUDA Toolkit",
-        "license_path": "libcufft/LICENSE.txt",
-        "version": "12.2.0.37",
-        "linux-x86_64": {
-            "relative_path": "libcufft/linux-x86_64/libcufft-linux-x86_64-12.2.0.37-archive.tar.xz",
-            "sha256": "2485f3a7be0493d5218b81b6def79abf38e3696c22a95b969d3b4e562d3211d1",
-            "md5": "b20b8632c110209836b098a649f2ec53",
-            "size": "362695272"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcufft/linux-sbsa/libcufft-linux-sbsa-12.2.0.37-archive.tar.xz",
-            "sha256": "ce7781d9b1f9c35f9ba4aba190e696c6b1f55d5f752505b6ada53d0508954924",
-            "md5": "11408790ab726653be96ab1226b0f4d5",
-            "size": "363733968"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcufft/windows-x86_64/libcufft-windows-x86_64-12.2.0.37-archive.zip",
-            "sha256": "e2667a2a69864e833b3b584b0b31c2abf627ea73055a3a7570a88b45d4d08650",
-            "md5": "9f523aa934ac9d73c3f2321d4ec096cd",
-            "size": "216183815"
-        }
-    },
-    "libcufile": {
-        "name": "CUDA cuFile",
-        "license": "CUDA Toolkit",
-        "license_path": "libcufile/LICENSE.txt",
-        "version": "1.17.0.44",
-        "linux-x86_64": {
-            "relative_path": "libcufile/linux-x86_64/libcufile-linux-x86_64-1.17.0.44-archive.tar.xz",
-            "sha256": "b68ea3eaa34f705d661344ddb9a9d8232abadd6898fce4fc6fcd0337b2195bbb",
-            "md5": "daa6cadb7aaa6ff41d4a765b53612e33",
-            "size": "44429932"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcufile/linux-sbsa/libcufile-linux-sbsa-1.17.0.44-archive.tar.xz",
-            "sha256": "8166196c494dfbc7e078afa2b3d6c02d82e58ea4e3ce2719339dd6225d7e5a72",
-            "md5": "b53f10f4f46604c5952272921c603e39",
-            "size": "44000596"
-        }
-    },
-    "libcuobjclient": {
-        "name": "CUDA cuObject Client",
-        "license": "CUDA Toolkit",
-        "license_path": "libcuobjclient/LICENSE.txt",
-        "version": "1.1.0.44",
-        "linux-x86_64": {
-            "relative_path": "libcuobjclient/linux-x86_64/libcuobjclient-linux-x86_64-1.1.0.44-archive.tar.xz",
-            "sha256": "e86b350fbfe36024ce8df8efbbca9e4007e30f5a07432a112433f821751b3854",
-            "md5": "a08c3e62fea84983949481b5b406fba9",
-            "size": "153620"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcuobjclient/linux-sbsa/libcuobjclient-linux-sbsa-1.1.0.44-archive.tar.xz",
-            "sha256": "bab66b1e6a717c088f1e9213b833a8be7bf53a4d95a85482ba1c0cc004bf9680",
-            "md5": "652141299f665b48762a68ad059bcd87",
-            "size": "152564"
-        }
-    },
-    "libcurand": {
-        "name": "CUDA cuRAND",
-        "license": "CUDA Toolkit",
-        "license_path": "libcurand/LICENSE.txt",
-        "version": "10.4.2.51",
-        "linux-x86_64": {
-            "relative_path": "libcurand/linux-x86_64/libcurand-linux-x86_64-10.4.2.51-archive.tar.xz",
-            "sha256": "a089985ac24fff42b719ab42a015c7df39cd721a3d83bfa4af9249b9fca883dc",
-            "md5": "51be8f9f882ab184e338c6333f2bdb24",
-            "size": "86632944"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcurand/linux-sbsa/libcurand-linux-sbsa-10.4.2.51-archive.tar.xz",
-            "sha256": "4808a52a0fe82391b90391e853d7b6e532af91bd01f78822869a17ad9d72e9f8",
-            "md5": "3b2f75577bace6db13729545ecbbc990",
-            "size": "87651024"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcurand/windows-x86_64/libcurand-windows-x86_64-10.4.2.51-archive.zip",
-            "sha256": "6971672940449b6325690ae889a41eac2a00a447ce28f4a8fa3578a2e29c87bb",
-            "md5": "433f56764726e9cc975b30d002bdba1e",
-            "size": "55030112"
-        }
-    },
-    "libcusolver": {
-        "name": "CUDA cuSOLVER",
-        "license": "CUDA Toolkit",
-        "license_path": "libcusolver/LICENSE.txt",
-        "version": "12.1.0.51",
-        "linux-x86_64": {
-            "relative_path": "libcusolver/linux-x86_64/libcusolver-linux-x86_64-12.1.0.51-archive.tar.xz",
-            "sha256": "81ce34ee5d0ab2f619c2b5108da0a74d15141c9e900c384568aa84a3618109f2",
-            "md5": "b1118a0bc688a599e0c8ff7e4ec2925c",
-            "size": "252843536"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcusolver/linux-sbsa/libcusolver-linux-sbsa-12.1.0.51-archive.tar.xz",
-            "sha256": "9e8a46246ce5b194a4ad67bfe83f39ed1831863360cdd9c5ef2a4182ba8b4640",
-            "md5": "64717bf9d88f54795cd6f801832762f9",
-            "size": "279899680"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcusolver/windows-x86_64/libcusolver-windows-x86_64-12.1.0.51-archive.zip",
-            "sha256": "f00ba328579f0b939e99adcfb4f71cf7ead323cf6d06b4b2b42ff1216eab0844",
-            "md5": "2c87fcff1b3f70a119f88d811c54f25f",
-            "size": "194271069"
-        }
-    },
-    "libcusparse": {
-        "name": "CUDA cuSPARSE",
-        "license": "CUDA Toolkit",
-        "license_path": "libcusparse/LICENSE.txt",
-        "version": "12.7.9.17",
-        "linux-x86_64": {
-            "relative_path": "libcusparse/linux-x86_64/libcusparse-linux-x86_64-12.7.9.17-archive.tar.xz",
-            "sha256": "ccca88501fe9a432b199f489137f6edd76984fb2aa03108dab07fa475b9aa8bd",
-            "md5": "1b07fb614f96c52ee8f65605be338119",
-            "size": "286186352"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcusparse/linux-sbsa/libcusparse-linux-sbsa-12.7.9.17-archive.tar.xz",
-            "sha256": "8101fb23683820618a84ea90332723ff536a6d6fa6341b953f09066348cdb29e",
-            "md5": "f80bce0c136228e1ada03e942e0d6db8",
-            "size": "318782568"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcusparse/windows-x86_64/libcusparse-windows-x86_64-12.7.9.17-archive.zip",
-            "sha256": "5f0c5a3b94256379f899f8f56fe71f5b765a891283ae34b5e759178894cf60ce",
-            "md5": "22735aec90d0afa448271093c709cbb6",
-            "size": "149110272"
-        }
-    },
-    "libnpp": {
-        "name": "CUDA NPP",
-        "license": "CUDA Toolkit",
-        "license_path": "libnpp/LICENSE.txt",
-        "version": "13.1.0.44",
-        "linux-x86_64": {
-            "relative_path": "libnpp/linux-x86_64/libnpp-linux-x86_64-13.1.0.44-archive.tar.xz",
-            "sha256": "096a2159b896a722c60e0415a7609a4ec5d32ff1133ca188fd8351082f47c881",
-            "md5": "86ea6710ba4990fb3fb3dcd23930f3e0",
-            "size": "224958744"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnpp/linux-sbsa/libnpp-linux-sbsa-13.1.0.44-archive.tar.xz",
-            "sha256": "8bf5267876ec5d65aa9ecc1c5401c9533e56b6a2dd265d6e2955c8d222b7bc11",
-            "md5": "92a01e67efad57947387d7dd597869a4",
-            "size": "254134348"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnpp/windows-x86_64/libnpp-windows-x86_64-13.1.0.44-archive.zip",
-            "sha256": "4415afc198320c51fba812226d4aff30dcad72c5dec0038768aaa137aaf2f134",
-            "md5": "ba1c4dcbf7066286077142200e60a5ff",
-            "size": "133177264"
-        }
-    },
-    "libnvfatbin": {
-        "name": "NVIDIA compiler library for fatbin interaction",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvfatbin/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "libnvfatbin/linux-x86_64/libnvfatbin-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "a390025fe4c3f54f3a4b45313acdc30de183e61e6189f5c56d2571b1d7411203",
-            "md5": "f71abf3b9796dd4dc875a11789098d91",
-            "size": "950824"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvfatbin/linux-sbsa/libnvfatbin-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "7acd39d2efc626ab9a3669957015bb1e66dc2559a8bb6cd226991ea06cfc6a65",
-            "md5": "83e533c93cb84ec60ce9242367c47d6a",
-            "size": "885164"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvfatbin/windows-x86_64/libnvfatbin-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "f566db14bf16c4a0400e2f93378e2adb11cfac63da2cefc34274093326f30b5a",
-            "md5": "526884b0e64c96cf21347474efe7b8a3",
-            "size": "2264540"
-        }
-    },
-    "libnvidia_nscq": {
-        "name": "NVIDIA NSCQ API",
-        "license": "NVIDIA Driver",
-        "license_path": "libnvidia_nscq/LICENSE.txt",
-        "version": "595.45.04",
-        "linux-x86_64": {
-            "relative_path": "libnvidia_nscq/linux-x86_64/libnvidia_nscq-linux-x86_64-595.45.04-archive.tar.xz",
-            "sha256": "9b54d016307a2dfe7d5f66ea38a7b0adab9c7ea8624261b8169f668d2ac16dab",
-            "md5": "d9f2d1bfb5140aa89eadc0109a3f9395",
-            "size": "380200"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvidia_nscq/linux-sbsa/libnvidia_nscq-linux-sbsa-595.45.04-archive.tar.xz",
-            "sha256": "710c9aeeaea769b4a37c953c14403fe379d8751ecc1969528eaab28a6c978557",
-            "md5": "756664a9d6a653e0ee7c86df31942d03",
-            "size": "350864"
-        }
-    },
-    "libnvjitlink": {
-        "name": "NVIDIA compiler library for JIT LTO functionality",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvjitlink/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "libnvjitlink/linux-x86_64/libnvjitlink-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "da61b98d12fcba818967a39fdd282f42718477f02765515223678c0abdd0ce25",
-            "md5": "7b63765b89c1872e9b72461bd1686541",
-            "size": "56229472"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvjitlink/linux-sbsa/libnvjitlink-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "505bc52ad0596d1486e8d44a260b2db5f02fbe257de4a108ab006d6851084af2",
-            "md5": "42d1a3c85752eb779c1a46f83ffc797b",
-            "size": "51637080"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvjitlink/windows-x86_64/libnvjitlink-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "b192c79a449efc6a6593be46bc56928281789a4bb0b8714321c8a1b1684ff74f",
-            "md5": "714aa787ce42d1b43899680f37ee8d0c",
-            "size": "271884540"
-        }
-    },
-    "libnvjpeg": {
-        "name": "CUDA nvJPEG",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvjpeg/LICENSE.txt",
-        "version": "13.0.4.44",
-        "linux-x86_64": {
-            "relative_path": "libnvjpeg/linux-x86_64/libnvjpeg-linux-x86_64-13.0.4.44-archive.tar.xz",
-            "sha256": "480dfbbc225c32bd54020e94f638379f875e274932594b651583a91e59aec52b",
-            "md5": "f6153c1c578f6fb7ed2921831c0b6544",
-            "size": "3530164"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvjpeg/linux-sbsa/libnvjpeg-linux-sbsa-13.0.4.44-archive.tar.xz",
-            "sha256": "5de450887cd2c8d7a5d5246bf20e47c742e6d8d7ab689b4d580964cb4fc5726e",
-            "md5": "4db0e50a6713cf05eccb98fa743d90e8",
-            "size": "3387104"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvjpeg/windows-x86_64/libnvjpeg-windows-x86_64-13.0.4.44-archive.zip",
-            "sha256": "09b622c70c37540e5b58cc47e3b249826f5febc63950dd98e8c03831f80db86f",
-            "md5": "6e28936cc3304fae4d333bb5818d4664",
-            "size": "3149856"
-        }
-    },
-    "libnvptxcompiler": {
-        "name": "CUDA libnvptxcompiler",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvptxcompiler/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "libnvptxcompiler/linux-x86_64/libnvptxcompiler-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "52f5aba45e25c3941c38fcae3c4e8c014771c6d9ad73d6427255f9e154bec68d",
-            "md5": "57500ba7001b2e236a0b9bd1be29de71",
-            "size": "14279640"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvptxcompiler/linux-sbsa/libnvptxcompiler-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "711c065859baf208928eee281c5df83c945baedb35a28a179e25bedd4490d2fd",
-            "md5": "1ec01a775c334d70709ebeff9f4216dc",
-            "size": "13621312"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvptxcompiler/windows-x86_64/libnvptxcompiler-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "19c12ad13d8d0a7ee2ad9f9896f18be3052684aa0b3e199ba57f344482dce45b",
-            "md5": "edfdea2a74b887196e27006a16780742",
-            "size": "47586609"
-        }
-    },
-    "libnvsdm": {
-        "name": "NVSDM",
-        "license": "NVIDIA Driver",
-        "license_path": "libnvsdm/LICENSE.txt",
-        "version": "595.45.04",
-        "linux-x86_64": {
-            "relative_path": "libnvsdm/linux-x86_64/libnvsdm-linux-x86_64-595.45.04-archive.tar.xz",
-            "sha256": "49499b76f70f188db743ca5dfaeb88936b270a9e4687384db5874fd5f335568d",
-            "md5": "68e4a17e681e2a2880f55aa5b852b64a",
-            "size": "506888"
-        }
-    },
-    "libnvvm": {
-        "name": "CUDA NVVM",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvvm/LICENSE.txt",
-        "version": "13.2.51",
-        "linux-x86_64": {
-            "relative_path": "libnvvm/linux-x86_64/libnvvm-linux-x86_64-13.2.51-archive.tar.xz",
-            "sha256": "e013fce38130d2337ea695aadc5ddd5dcfb78f9107903d72492b9819539749bb",
-            "md5": "a4a7cdc9ec0161ed0a67ed7ee43c6495",
-            "size": "45458632"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvvm/linux-sbsa/libnvvm-linux-sbsa-13.2.51-archive.tar.xz",
-            "sha256": "366da4383992b8d13df63ffecd3a8315815955f50da0c0288ca5123212f67e02",
-            "md5": "e0fc6fdafecfb29278294d7085692856",
-            "size": "40287152"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvvm/windows-x86_64/libnvvm-windows-x86_64-13.2.51-archive.zip",
-            "sha256": "ef2a24cf40f9394e2f13df5a8a7315c65325103006a53692cd12b8c48431e372",
-            "md5": "06d64f89f592102abd3fa02738633180",
-            "size": "55236024"
-        }
-    },
-    "mft": {
-        "name": "NVLink 5 MFT",
-        "license": "NVIDIA Proprietary",
-        "license_path": "mft/LICENSE.txt",
-        "version": "4.34.1.12",
-        "linux-x86_64": {
-            "relative_path": "mft/linux-x86_64/mft-linux-x86_64-4.34.1.12-archive.tar.xz",
-            "sha256": "ea780986d5c83f877726c53f29ea5743ea562db0315cad34d645f007c6772fce",
-            "md5": "fe6c133221c8c8bae5521033919b56e0",
-            "size": "47099756"
-        },
-        "linux-sbsa": {
-            "relative_path": "mft/linux-sbsa/mft-linux-sbsa-4.34.1.12-archive.tar.xz",
-            "sha256": "f5cb79bb3f76047b88049d63d91322fa3127b64043dc280877b6c103d47a36c5",
-            "md5": "032caa84c7552e8c24e248b2e290490e",
-            "size": "35489392"
-        }
-    },
-    "mft_autocomplete": {
-        "name": "NVLink 5 MFT AUTOCOMPLETE",
-        "license": "NVIDIA Proprietary",
-        "license_path": "mft_autocomplete/LICENSE.txt",
-        "version": "4.34.1.12",
-        "linux-x86_64": {
-            "relative_path": "mft_autocomplete/linux-x86_64/mft_autocomplete-linux-x86_64-4.34.1.12-archive.tar.xz",
-            "sha256": "a0e13bb581758ed59a0bc67f2f81f985ddbcad39385694679c75e2c34bcbde98",
-            "md5": "530c23ca7aca773eaebde21d6aa65b27",
-            "size": "12172"
-        },
-        "linux-sbsa": {
-            "relative_path": "mft_autocomplete/linux-sbsa/mft_autocomplete-linux-sbsa-4.34.1.12-archive.tar.xz",
-            "sha256": "04e407680854f0cca5d0a4e52170d783ffcdee960f61bb189b6aa8d4c544204b",
-            "md5": "f85b4c2429a6f16a0314fef0caf2d772",
-            "size": "12176"
-        }
-    },
-    "mft_oem": {
-        "name": "NVLink 5 MFT OEM",
-        "license": "NVIDIA Proprietary",
-        "license_path": "mft_oem/LICENSE.txt",
-        "version": "4.34.1.12",
-        "linux-x86_64": {
-            "relative_path": "mft_oem/linux-x86_64/mft_oem-linux-x86_64-4.34.1.12-archive.tar.xz",
-            "sha256": "b61a33188df931ce8f1948e1c62e2ac64958151a9226c584d5526ce82f665403",
-            "md5": "17763d01cd170e14d01f1fec83053d53",
-            "size": "3003264"
-        },
-        "linux-sbsa": {
-            "relative_path": "mft_oem/linux-sbsa/mft_oem-linux-sbsa-4.34.1.12-archive.tar.xz",
-            "sha256": "a5970eb6528e4497fb0c9c4f11fa50ca2c12c4c3e0158ef74db78aec86f2fc19",
-            "md5": "8478b5bfef21fc6b9ed62dc1cf4b4c60",
-            "size": "2471524"
-        }
-    },
-    "nsight_compute": {
-        "name": "Nsight Compute",
-        "license": "NVIDIA SLA",
-        "license_path": "nsight_compute/LICENSE.txt",
-        "version": "2026.1.0.9",
-        "linux-x86_64": {
-            "relative_path": "nsight_compute/linux-x86_64/nsight_compute-linux-x86_64-2026.1.0.9-archive.tar.xz",
-            "sha256": "b1b66bb1dde0e8216d6761189ab548ed564964f2e9c1e488be2cffc5fd545661",
-            "md5": "75538811f3896070f4fcc598fad6ff83",
-            "size": "337790532"
-        },
-        "linux-sbsa": {
-            "relative_path": "nsight_compute/linux-sbsa/nsight_compute-linux-sbsa-2026.1.0.9-archive.tar.xz",
-            "sha256": "25420c7f12640464cdb47eb408b17263d562f28027b89e4ceec6f405d7606d8c",
-            "md5": "5f27d5ce30a35581e46aff53ee382a41",
-            "size": "116964072"
-        },
-        "windows-x86_64": {
-            "relative_path": "nsight_compute/windows-x86_64/nsight_compute-windows-x86_64-2026.1.0.9-archive.zip",
-            "sha256": "0759b2b7f8837dc7e76e5700bbd9a8340e575bc174ee15afa7787549c16ba3ef",
-            "md5": "9a67d45004f1495dd219922c569177b7",
-            "size": "421784185"
-        }
-    },
-    "nsight_systems": {
-        "name": "Nsight Systems",
-        "license": "NVIDIA SLA",
-        "license_path": "nsight_systems/LICENSE.txt",
-        "version": "2025.6.3.343",
-        "linux-x86_64": {
-            "relative_path": "nsight_systems/linux-x86_64/nsight_systems-linux-x86_64-2025.6.3.343-archive.tar.xz",
-            "sha256": "83196a94a79100faa09e70dea5e4ddfcabb88a1824de1eea6e84e7c548de1be7",
-            "md5": "11425a8bf3b33243776ce713c1a2180f",
-            "size": "1119106912"
-        },
-        "linux-sbsa": {
-            "relative_path": "nsight_systems/linux-sbsa/nsight_systems-linux-sbsa-2025.6.3.343-archive.tar.xz",
-            "sha256": "0ea6098fd201eecae071461dda7a4f5358de383109fdaa9ebb5221b06af550c9",
-            "md5": "a965c78b31212506e63134ecf4991b60",
-            "size": "1120017636"
-        },
-        "windows-x86_64": {
-            "relative_path": "nsight_systems/windows-x86_64/nsight_systems-windows-x86_64-2025.6.3.343-archive.zip",
-            "sha256": "fa00ae96aa9fafea6a31eec3d588e1f95e46711304d8324146156cd9483268c0",
-            "md5": "a5ec25f9e87756fdbcd750e24e34157a",
-            "size": "530874505"
-        }
-    },
-    "nsight_vse": {
-        "name": "Nsight Visual Studio Edition (VSE)",
-        "license": "NVIDIA SLA",
-        "license_path": "nsight_vse/LICENSE.txt",
-        "version": "2026.1.0.25345",
-        "windows-x86_64": {
-            "relative_path": "nsight_vse/windows-x86_64/nsight_vse-windows-x86_64-2026.1.0.25345-archive.zip",
-            "sha256": "4b043b2e79987c342bab231ad98e5b973b360a7d6acb095b9c5a73c5bbd8e22f",
-            "md5": "c3b3c27d8e5a3a9859ed0a41b9ef4817",
-            "size": "81273792"
-        }
-    },
-    "nvidia_driver": {
-        "name": "NVIDIA Linux Driver",
-        "license": "NVIDIA Driver",
-        "license_path": "nvidia_driver/LICENSE.txt",
-        "version": "595.45.04",
-        "linux-x86_64": {
-            "relative_path": "nvidia_driver/linux-x86_64/nvidia_driver-linux-x86_64-595.45.04-archive.tar.xz",
-            "sha256": "a323d7157b33a0d27f9deef86a8b004ad622b91e739cec8fcf5e3aa1b426ee79",
-            "md5": "0c403e4ae8a15bda708a52ca19d496b6",
-            "size": "515148140"
-        },
-        "linux-sbsa": {
-            "relative_path": "nvidia_driver/linux-sbsa/nvidia_driver-linux-sbsa-595.45.04-archive.tar.xz",
-            "sha256": "b355095036c08b2238631f0f3b09ed81f384cc7d0745b54a0c7827e0076cb352",
-            "md5": "ee12875042cac18c07060105fd659c76",
-            "size": "374045144"
-        }
-    },
-    "nvidia_fs": {
-        "name": "NVIDIA filesystem",
-        "license": "CUDA Toolkit",
-        "license_path": "nvidia_fs/LICENSE.txt",
-        "version": "2.28.2",
-        "linux-x86_64": {
-            "relative_path": "nvidia_fs/linux-x86_64/nvidia_fs-linux-x86_64-2.28.2-archive.tar.xz",
-            "sha256": "0ebebbb1fb0b70cce916addeb66b0c9738f3b61c8718c2c445597141e9560e2f",
-            "md5": "90f0807836d3b48d96412ba80fa4cfbb",
-            "size": "65512"
-        },
-        "linux-sbsa": {
-            "relative_path": "nvidia_fs/linux-sbsa/nvidia_fs-linux-sbsa-2.28.2-archive.tar.xz",
-            "sha256": "bf6c4c70466c756bf78097bfbf77a9459e7df358234f230bc2e16724beae5648",
-            "md5": "3e0741b97afe370b6df5bf8f661d82cb",
-            "size": "65528"
-        }
-    },
-    "nvlsm": {
-        "name": "NVLSM SM component",
-        "license": "NVIDIA Proprietary",
-        "license_path": "nvlsm/LICENSE.txt",
-        "version": "2025.10.11",
-        "linux-x86_64": {
-            "relative_path": "nvlsm/linux-x86_64/nvlsm-linux-x86_64-2025.10.11-archive.tar.xz",
-            "sha256": "4952d7a467e1e211e6154fb8c9bd9f69cc6ad6c62907dd96f396ea2038b858d5",
-            "md5": "564709b7f291ad05b58f3dfb9f218b74",
-            "size": "10433000"
-        },
-        "linux-sbsa": {
-            "relative_path": "nvlsm/linux-sbsa/nvlsm-linux-sbsa-2025.10.11-archive.tar.xz",
-            "sha256": "464a9a982da05188628c67198530a12026ca4be4621b77bfc69f6cc0fc028a40",
-            "md5": "79b05327720ab72a0748c0f66dce8b70",
-            "size": "9522724"
-        }
-    },
-    "visual_studio_integration": {
-        "name": "CUDA Visual Studio Integration",
-        "license": "CUDA Toolkit",
-        "license_path": "visual_studio_integration/LICENSE.txt",
-        "version": "13.2.20",
-        "windows-x86_64": {
-            "relative_path": "visual_studio_integration/windows-x86_64/visual_studio_integration-windows-x86_64-13.2.20-archive.zip",
-            "sha256": "82cdd1ed4e3b7924b25cf8831d26e48e0e94c8d7a03b54d7fcf2844b20924ef1",
-            "md5": "f9da4c80424d76ff5c97d13f632778ff",
-            "size": "1262829"
-        }
-    }
-}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.1.json
new file mode 100644
index 000000000000..d57eea6844b7
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.2.1.json
@@ -0,0 +1,1122 @@
+{
+    "release_date": "2026-04-13",
+    "release_label": "13.2.1",
+    "release_product": "cuda",
+    "collectx_bringup": {
+        "name": "UFM telemetry CollectX Bringup",
+        "license": "NVIDIA Proprietary",
+        "license_path": "collectx_bringup/LICENSE.txt",
+        "version": "1.22.1",
+        "linux-x86_64": {
+            "relative_path": "collectx_bringup/linux-x86_64/collectx_bringup-linux-x86_64-1.22.1-archive.tar.xz",
+            "sha256": "ba1676715cc32ddf9695e1e59fe283c0489a9a18f6a0bfdd1b0104631766a1ca",
+            "md5": "e480e74d2ca1ec226c1f15f47d0fac30",
+            "size": "142950700"
+        },
+        "linux-sbsa": {
+            "relative_path": "collectx_bringup/linux-sbsa/collectx_bringup-linux-sbsa-1.22.1-archive.tar.xz",
+            "sha256": "8f7dd62d0adf8dfd0543aa82c1859f161fea23e8d5bb5b4b2bcc698508329a22",
+            "md5": "5e44cf49922aec1937414c0f54b2e491",
+            "size": "125513356"
+        }
+    },
+    "cuda_cccl": {
+        "name": "CXX Core Compute Libraries",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cccl/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_cccl/linux-x86_64/cuda_cccl-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "1801f304d92085a327ab46db58264d7f7f48cce80f5825637c405c3a2410dadd",
+            "md5": "8f96687e430ec4414e96e64837f0614f",
+            "size": "1213540"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cccl/linux-sbsa/cuda_cccl-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "296248ed702ea9e1a5e43c367d7a09a9ce2fda8a8c21101c428ea79eecf1a46c",
+            "md5": "a7a4e61512c5b756d90ff012b8b4b4ba",
+            "size": "1213180"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cccl/windows-x86_64/cuda_cccl-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "4c799e2c502ccc9a712d90baa102d9a2f6c50d6303f9e07a227ef4756c4d0a6a",
+            "md5": "85632a6d1b9142adf67bb07735d94c8b",
+            "size": "3519616"
+        }
+    },
+    "cuda_compat": {
+        "name": "CUDA Forward Compatability",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_compat/LICENSE.txt",
+        "version": "595.58.03",
+        "linux-x86_64": {
+            "cuda13.2": {
+                "relative_path": "cuda_compat/linux-x86_64/cuda_compat-linux-x86_64-595.58.03_cuda13.2-archive.tar.xz",
+                "sha256": "f976f39fbd134af6d8a2daba08ead45c0867cf94129b3407651ca90a88b80e90",
+                "md5": "67ce646771b49d380ad774ff1e2d6b41",
+                "size": "96364312"
+            }
+        },
+        "cuda_variant": [
+            "13.2"
+        ],
+        "linux-sbsa": {
+            "cuda13.2": {
+                "relative_path": "cuda_compat/linux-sbsa/cuda_compat-linux-sbsa-595.58.03_cuda13.2-archive.tar.xz",
+                "sha256": "8f3deb972c9b7ccb1da2492f8b503b0de483ece09a85ada929e35be4c2689649",
+                "md5": "ddea480ddf7320d3905b202abb80622b",
+                "size": "87890192"
+            }
+        }
+    },
+    "cuda_compat_orin": {
+        "name": "CUDA compat orin L4T",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_compat_orin/LICENSE.txt",
+        "version": "13.2.44429113",
+        "linux-sbsa": {
+            "relative_path": "cuda_compat_orin/linux-sbsa/cuda_compat_orin-linux-sbsa-13.2.44429113-archive.tar.xz",
+            "sha256": "e67352f1007268ebff15f6d4323f3a1bad99e74bb00ef305e2923c92a52b7a20",
+            "md5": "ed37c7a45eeccfeeecd539d142e8bab5",
+            "size": "82005692"
+        }
+    },
+    "cuda_crt": {
+        "name": "CUDA CRT",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_crt/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_crt/linux-x86_64/cuda_crt-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "17e731ba749765c2e2e325e3bffecee94226c866cf59f13ba3792aa4f2b1bb31",
+            "md5": "0ad56a3a66495a8e8665e96637a23893",
+            "size": "80256"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_crt/linux-sbsa/cuda_crt-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "5704c8d2123abdfb34dcd19b1728f8ed10a112865e1685d33091f2f4efffecba",
+            "md5": "f5d8edb39af523e122eda695339aedf5",
+            "size": "80224"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_crt/windows-x86_64/cuda_crt-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "0e19f9d23451d77e32794d53bb110a4eecb26d9542391dbb3f997a688c9ddecc",
+            "md5": "672a1c15880dc8868b39d481dfb8bdc3",
+            "size": "139371"
+        }
+    },
+    "cuda_ctadvisor": {
+        "name": "ctadvisor",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_ctadvisor/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_ctadvisor/linux-x86_64/cuda_ctadvisor-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "0307e442d433904bf0ae63b752c0463975a579cd5f5c56adb671261574cf1b4e",
+            "md5": "ee735c6262a444a150190e1bb2c0c7f6",
+            "size": "784684"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_ctadvisor/linux-sbsa/cuda_ctadvisor-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "3b7d9182e74dfcb9261e26c087dbe82ae0a5e733024cbfc7f534ec07c0a68099",
+            "md5": "10c497affe9b0a4785df44a0af373af8",
+            "size": "697992"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_ctadvisor/windows-x86_64/cuda_ctadvisor-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "4ecc553a54781b98fba661deaee1c8172d442d54e82920a57b9f0bcc720ae96e",
+            "md5": "43d5451b0bebba7820f5ae92fafcb33e",
+            "size": "863785"
+        }
+    },
+    "cuda_cudart": {
+        "name": "CUDA Runtime (cudart)",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cudart/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_cudart/linux-x86_64/cuda_cudart-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "9502ab2c7824e5ef3b554d290b9f564c5026994f469b99c72451a53578f386b9",
+            "md5": "3d67f208d3904c1d27eb6258a4667f1a",
+            "size": "1545956"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cudart/linux-sbsa/cuda_cudart-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "42caf374e4e7e90ebcbb1470c08a51417c5a941e8c04b745d8be0ade759119fb",
+            "md5": "b3c8c31418bbd42f0776b6cc9b83ec5e",
+            "size": "1538408"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cudart/windows-x86_64/cuda_cudart-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "8c7f187543545cefdbf55f66ecb8c990e159e38a78694fda50e251fcb2f4fe5f",
+            "md5": "3b75036cf8f230773ac6142bc6d8ee4b",
+            "size": "3094062"
+        }
+    },
+    "cuda_culibos": {
+        "name": "CUDA MATH Library (cuda culibos)",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_culibos/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_culibos/linux-x86_64/cuda_culibos-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "1e6acf1fd637272d4eb1706aa68ed9bffd8768eac91bed2d3b376de19c58fa39",
+            "md5": "fbf511b80e455cd90a363d14ddc3bedf",
+            "size": "21460"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_culibos/linux-sbsa/cuda_culibos-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "4d90195b2a6b7d6a4b36583e8dead5f10fe702c4d76d5d1b78abc074bb2ec893",
+            "md5": "fe631ebdfe3c2758bffa6a741a6cf9e3",
+            "size": "21500"
+        }
+    },
+    "cuda_cuobjdump": {
+        "name": "cuobjdump",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cuobjdump/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_cuobjdump/linux-x86_64/cuda_cuobjdump-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "85541582eb4689e3012627913468ab14fda6676ee95e01b0247e5bd6a174dc61",
+            "md5": "261fbeb8d88201871950aac6e75ca540",
+            "size": "275408"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cuobjdump/linux-sbsa/cuda_cuobjdump-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "b0414bc750bd5087fa80020e208a0d72e76bfe0eeb201e3d46721fb4f783bda0",
+            "md5": "803b1aaa72ef13534dd16db7c8aa9451",
+            "size": "261956"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cuobjdump/windows-x86_64/cuda_cuobjdump-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "f41fd7ecb9de9db155a56aaf47d93ae407b73684ec434edd17c2637ddef9563e",
+            "md5": "1e3a7912225e652ab59efe9462895047",
+            "size": "6190179"
+        }
+    },
+    "cuda_cupti": {
+        "name": "CUPTI",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cupti/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_cupti/linux-x86_64/cuda_cupti-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "302209ad5e44bfdfdd701d035a70d1f9700cdafe46d31c229d31c2c93b906462",
+            "md5": "8821a9db83cb2e5dffce5a85475932ea",
+            "size": "17507124"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cupti/linux-sbsa/cuda_cupti-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "ff209d7c391d41141166b11e2235136c41f80b03b042e31de89a67eac1dd3017",
+            "md5": "e3d1277fdb22cbd92d35b160babeddda",
+            "size": "13579160"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cupti/windows-x86_64/cuda_cupti-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "4097fd774378c12a5cf8af1cf6c0f647b755981a3494492f300177b451113495",
+            "md5": "338ccaa7618580fe68a3cf4b4edb46e3",
+            "size": "13911303"
+        }
+    },
+    "cuda_cuxxfilt": {
+        "name": "CUDA cuxxfilt (demangler)",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cuxxfilt/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_cuxxfilt/linux-x86_64/cuda_cuxxfilt-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "f5cd88bd46fd8ce1af2d0f5c182a70d0c6a0a65934be87e171bdf1cff4c60e28",
+            "md5": "7ab32c5a2f4ba9f96cab119259805de5",
+            "size": "56528"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cuxxfilt/linux-sbsa/cuda_cuxxfilt-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "b438609456370de14d6f1634ef9dd56b42c4e301b549913b2d38b815f94b599a",
+            "md5": "a3a0758350dbe80ea213d17418df3fac",
+            "size": "53076"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cuxxfilt/windows-x86_64/cuda_cuxxfilt-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "75a5abadfbe5177314f097ac7982499e9a958e4e4983fee37d3a7902c0030c7a",
+            "md5": "a6639630a844b7478eb875991bade235",
+            "size": "187621"
+        }
+    },
+    "cuda_documentation": {
+        "name": "CUDA Documentation",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_documentation/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_documentation/linux-x86_64/cuda_documentation-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "af411369227274d213194ee5321f270006fbf31aadab29234461c7caba404d3f",
+            "md5": "3d38cf8e146d24b6015104fb801d0087",
+            "size": "68008"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_documentation/linux-sbsa/cuda_documentation-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "5b2aabc45afb5d4c284ed4c424b577fe191cdb9e53fa6d18869931aa07e915f6",
+            "md5": "9c3f421dfdec6199883a03ba680165ee",
+            "size": "68172"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_documentation/windows-x86_64/cuda_documentation-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "f10c0cf8c0ff4ba47f9257f7fd96c346592adf52bf0551c1aba78bbcbf94d449",
+            "md5": "93f303cabc5b6e55b98879818a48949e",
+            "size": "108118"
+        }
+    },
+    "cuda_gdb": {
+        "name": "CUDA GDB",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_gdb/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_gdb/linux-x86_64/cuda_gdb-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "4fe02b41f87d11db6fc48f2b0eb799dcdc55c27b1115d0e97d8f2ab733c0314d",
+            "md5": "d7ed88e513ad4f8211dc9d7b281c29c2",
+            "size": "94375064"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_gdb/linux-sbsa/cuda_gdb-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "60528458209c5e4c2fd019d65cbaca12cd86e6484d314363e85597b41c69ba1a",
+            "md5": "5d84c51481d657c4e7b53c167a0da972",
+            "size": "92068008"
+        }
+    },
+    "cuda_nsight": {
+        "name": "Nsight Eclipse Edition Plugin",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nsight/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_nsight/linux-x86_64/cuda_nsight-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "d3fe0b2d9b5f7063fe44ea68d4a172e2f5aae60ea5ba37b2df65a972069e441a",
+            "md5": "591e15d2a8438f2f9191495e65a86fd2",
+            "size": "118690772"
+        }
+    },
+    "cuda_nvcc": {
+        "name": "CUDA NVCC",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvcc/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "1dc73b03f1d74081866986ca406f7b5981d14306ccbb03127ba45401f36e1862",
+            "md5": "51386c95804af58783dcba465ae0cb10",
+            "size": "31106340"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvcc/linux-sbsa/cuda_nvcc-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "02ae0459399e8ee851150c5489c0193bb699e4b2e8aed8ba58986e4bca9eb799",
+            "md5": "d835bcec804f5b94e60b022712ded880",
+            "size": "26697504"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvcc/windows-x86_64/cuda_nvcc-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "da33f46a1a907a12abd0c192bbe907057b1e2269fdccfc778101fb02161e1c59",
+            "md5": "f536d1ad1e0fcc4131573f72d0201cc9",
+            "size": "31257705"
+        }
+    },
+    "cuda_nvdisasm": {
+        "name": "CUDA nvdisasm",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvdisasm/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvdisasm/linux-x86_64/cuda_nvdisasm-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "4a09184fe49bf9825cc21f0e7fa2133a0eeb75a85b125671ac40acb3fe1150d6",
+            "md5": "63f43c8bbe2cf8a3ebfdd8409eaf5c52",
+            "size": "4282248"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvdisasm/linux-sbsa/cuda_nvdisasm-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "0917e7291f41b6a32b5350e5c5e6f80ae8ca873a2504a0e9b2233b74bafe5cae",
+            "md5": "ae9f042558851bc704666162346db81a",
+            "size": "4220716"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvdisasm/windows-x86_64/cuda_nvdisasm-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "6fa14f9f0a4c6ac85cc1ed07d412c05100f2e9a89860857ef0b04e0fc25945b1",
+            "md5": "50616ed2cafee6e802645db88362ceff",
+            "size": "4623544"
+        }
+    },
+    "cuda_nvml_dev": {
+        "name": "CUDA NVML Headers",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvml_dev/LICENSE.txt",
+        "version": "13.2.82",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvml_dev/linux-x86_64/cuda_nvml_dev-linux-x86_64-13.2.82-archive.tar.xz",
+            "sha256": "3065e63e8c3f0e287a564c83030c65a5f054a792e7d909f14697d6f573f916c6",
+            "md5": "bd8ba8fbe0c66de944bd77b6842c504d",
+            "size": "146296"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvml_dev/linux-sbsa/cuda_nvml_dev-linux-sbsa-13.2.82-archive.tar.xz",
+            "sha256": "ab67085252164ca56a5ea829ed99c3c15e1f83de646177dec7aea308a0212b73",
+            "md5": "f73d3ca114aecd708d658fb019dab9a0",
+            "size": "148912"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvml_dev/windows-x86_64/cuda_nvml_dev-windows-x86_64-13.2.82-archive.zip",
+            "sha256": "b24e8af8b1c369fe280d6895829b0d42177d5844a7cb3b79238e51e9c852f06c",
+            "md5": "d02f19e44a5e98bccef8cc333ed4a3c1",
+            "size": "170569"
+        }
+    },
+    "cuda_nvprune": {
+        "name": "CUDA nvprune",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvprune/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvprune/linux-x86_64/cuda_nvprune-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "2cd07b61c1456ad2dacd378be5ca44391605d8d1dbe327634c72f6f5a601db62",
+            "md5": "f445114334bc1d7532e089fd6826217d",
+            "size": "523524"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvprune/linux-sbsa/cuda_nvprune-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "c2b0867c904e3c68fdd2e47e09720c290e95dde84a729e983e35deb0ad385bb2",
+            "md5": "4bc109c27a522b618bbca8cbbbfc632b",
+            "size": "479588"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvprune/windows-x86_64/cuda_nvprune-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "1453e3ab3ff865f3f3fb7077ffe86643426610bd26f772f9f9ae26b3b8c69fb5",
+            "md5": "da1237e936eadcfafe7892a085007e41",
+            "size": "2884343"
+        }
+    },
+    "cuda_nvrtc": {
+        "name": "CUDA NVRTC",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvrtc/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvrtc/linux-x86_64/cuda_nvrtc-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "99dec7ff38d8540b0cb7bdc7b3c8b12b87db83f0f1023ad5f1ed8b51b4af1272",
+            "md5": "a75c807102c900ae65edbc134a91a24b",
+            "size": "60715040"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvrtc/linux-sbsa/cuda_nvrtc-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "a9f4bd677aa1ea9e11e492694080661ca062d165f1ec54ff7b207fa33353a4f4",
+            "md5": "d186f4c184f6c0e97cc295970e063b16",
+            "size": "55618860"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvrtc/windows-x86_64/cuda_nvrtc-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "579df19af628f849188b3198c185c4ada658e1681275a7895b208b2782eed33a",
+            "md5": "54f4e5fd671320b4bca165e0f866a0ef",
+            "size": "288196255"
+        }
+    },
+    "cuda_nvtx": {
+        "name": "CUDA NVTX",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvtx/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvtx/linux-x86_64/cuda_nvtx-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "731246c65881fa5bab9b48ee66aa44a8f578cafc40b0e6ed706359d260a306e7",
+            "md5": "5722134b9180c944d70d0120bdb41210",
+            "size": "97648"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvtx/linux-sbsa/cuda_nvtx-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "5204874402c29651caed2608d2fdad52bc30f954b0bba74b111cb1d0bac78c85",
+            "md5": "806fa4cb38444d29a2d5079911e96b39",
+            "size": "98204"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvtx/windows-x86_64/cuda_nvtx-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "fef2f6eb480321ef46195c95b44e6addecc9be7fb351e0a72c74c21905f54e88",
+            "md5": "53aeabe493eed0469658c9baa6d493d1",
+            "size": "152552"
+        }
+    },
+    "cuda_opencl": {
+        "name": "CUDA OpenCL",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_opencl/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_opencl/linux-x86_64/cuda_opencl-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "c7a7febcac431426c5cf8e4dfcdeb28d1be05fa2eb6572f2abc821d12b20ad6b",
+            "md5": "c1740b74e4b2bdd7dc2c38fe49efe5af",
+            "size": "95184"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_opencl/windows-x86_64/cuda_opencl-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "d0df29b99d75b4e1f00c8b7d062cccefb84999937e56eb661d1a4b2307d366bb",
+            "md5": "59a4aa7ff299a853471947f1f5c3226c",
+            "size": "140994"
+        }
+    },
+    "cuda_profiler_api": {
+        "name": "CUDA Profiler API",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_profiler_api/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-x86_64": {
+            "relative_path": "cuda_profiler_api/linux-x86_64/cuda_profiler_api-linux-x86_64-13.2.75-archive.tar.xz",
+            "sha256": "20039ac36d2a7f5000bd0e2faf9f52358cad42a01710ffb6acdfac3a5746a3d0",
+            "md5": "632b1d649869f32565fda709612e48fc",
+            "size": "17128"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_profiler_api/linux-sbsa/cuda_profiler_api-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "85f4bae4d76b293e34570bab3385d2a9f5194457e4ef4016d1d0d5aaa6ddf008",
+            "md5": "6b7262dd155adb0d29fe84e2f5005d8d",
+            "size": "17120"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_profiler_api/windows-x86_64/cuda_profiler_api-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "dae9fa61d1049db5a72965d1e3d50b21a5db6aab9ffca84c529b0c2e922622ab",
+            "md5": "743ab6c62b2d7197ac5edf8f46be7d31",
+            "size": "21253"
+        }
+    },
+    "cuda_sandbox_dev": {
+        "name": "CUDA nvsandboxutils Headers",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_sandbox_dev/LICENSE.txt",
+        "version": "13.2.82",
+        "linux-x86_64": {
+            "relative_path": "cuda_sandbox_dev/linux-x86_64/cuda_sandbox_dev-linux-x86_64-13.2.82-archive.tar.xz",
+            "sha256": "8f3fe31a79c453df85e40a78d7f89942d52969d6fd772312ca5d1858fc7ad0ad",
+            "md5": "d46964d7e52726b4a70a6ccddf5e4da1",
+            "size": "30240"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_sandbox_dev/linux-sbsa/cuda_sandbox_dev-linux-sbsa-13.2.82-archive.tar.xz",
+            "sha256": "8969b4b1f0c1b47c2cd9d1e37ca24bb74185400ed09f61529f2c00302a28081c",
+            "md5": "afdef061a1a975f48e4dbc40abcd0c0b",
+            "size": "30848"
+        }
+    },
+    "cuda_sanitizer_api": {
+        "name": "CUDA Compute Sanitizer API",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_sanitizer_api/LICENSE.txt",
+        "version": "13.2.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_sanitizer_api/linux-x86_64/cuda_sanitizer_api-linux-x86_64-13.2.76-archive.tar.xz",
+            "sha256": "a2d2f5de80ff60e6c4b147aa527dc2235dc06504fd5211ab5cd04fd180f49d3d",
+            "md5": "4b20614e613703848ab378ea31e882fa",
+            "size": "10443068"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_sanitizer_api/linux-sbsa/cuda_sanitizer_api-linux-sbsa-13.2.76-archive.tar.xz",
+            "sha256": "68be35579e0508782b4ebc11a501695f4b4100bda64589a8111b8bb809c22b22",
+            "md5": "e763b8796c5caf34297afb91e4cf0884",
+            "size": "7410384"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_sanitizer_api/windows-x86_64/cuda_sanitizer_api-windows-x86_64-13.2.76-archive.zip",
+            "sha256": "b5a0b81e6f62c0ccd7f4830b7d0c37049e1780f1684018597d97a89f957fa247",
+            "md5": "db16ec9c9a12ea3440b4e9899f020b49",
+            "size": "10541068"
+        }
+    },
+    "cuda_tileiras": {
+        "name": "CUDA TileIR",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_tileiras/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "cuda_tileiras/linux-x86_64/cuda_tileiras-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "59dc5682a5bb2ad0068d1661810910c43d6bff37eca1cd7b27eee86423a58195",
+            "md5": "5db77519cc30e229ce9be60326812cfc",
+            "size": "26093056"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_tileiras/linux-sbsa/cuda_tileiras-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "fac4994a68826c0fb79174200c6e8797b2a685203348a34bd5d3b4d8183be0bb",
+            "md5": "ebce8900796e956d41736a2bb6b6fd18",
+            "size": "23733136"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_tileiras/windows-x86_64/cuda_tileiras-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "a1843d3c52e89a4ad0190209649a336e5fe24e00089377b65c7092a7127fac3f",
+            "md5": "0322b8733d558c3b1235fbb6cdf7e5e0",
+            "size": "28614616"
+        }
+    },
+    "driver_assistant": {
+        "name": "NVIDIA Driver Assistant",
+        "license": "MIT",
+        "license_path": "driver_assistant/LICENSE.txt",
+        "version": "0.43.58.03",
+        "linux-all": {
+            "relative_path": "driver_assistant/source/driver_assistant-0.43.58.03-archive.tar.xz",
+            "sha256": "0978745a342750ad383a9d79c8bd09e5b08a5405242764a0d41f40e14d588efe",
+            "md5": "d215197a7f0f94cd66d50c60db17d1fd",
+            "size": "39588"
+        }
+    },
+    "fabricmanager": {
+        "name": "NVIDIA Fabric Manager",
+        "license": "NVIDIA Driver",
+        "license_path": "fabricmanager/LICENSE.txt",
+        "version": "595.58.03",
+        "linux-x86_64": {
+            "relative_path": "fabricmanager/linux-x86_64/fabricmanager-linux-x86_64-595.58.03-archive.tar.xz",
+            "sha256": "ea86951987ced2c2bbed1a9a9037e917dd2268add0ec484db9216e843d8b7de8",
+            "md5": "8761b4b5f371b7e87b2b82141c901311",
+            "size": "8854556"
+        },
+        "linux-sbsa": {
+            "relative_path": "fabricmanager/linux-sbsa/fabricmanager-linux-sbsa-595.58.03-archive.tar.xz",
+            "sha256": "4e50d4040ae85922823378023d5977fba7b61c840eaa174f976d17c073d8ba83",
+            "md5": "dd5774a3e234894bdf3679380558558a",
+            "size": "8067844"
+        }
+    },
+    "imex": {
+        "name": "NVIDIA IMEX",
+        "license": "NVIDIA Driver",
+        "license_path": "imex/LICENSE.txt",
+        "version": "595.58.03",
+        "linux-x86_64": {
+            "relative_path": "imex/linux-x86_64/imex-linux-x86_64-595.58.03-archive.tar.xz",
+            "sha256": "fdd7d173ab9d7191679861fd82af04c337cdcaed2ab6d9d22ca5ff3716bc2da5",
+            "md5": "976db710b56febded478c632d2051d39",
+            "size": "7774160"
+        },
+        "linux-sbsa": {
+            "relative_path": "imex/linux-sbsa/imex-linux-sbsa-595.58.03-archive.tar.xz",
+            "sha256": "ae1c7769de5d6089cf253c125106ff5f0fe1536e82bb1987dce6ee6fefd98b0f",
+            "md5": "ea980d4922313e06292006968701e114",
+            "size": "7217600"
+        }
+    },
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "CUDA Toolkit",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "13.4.0.1",
+        "linux-x86_64": {
+            "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.4.0.1-archive.tar.xz",
+            "sha256": "eda8001ac6b9a6ad862d054aa9b502ff39684147f1e86d02cc0a58a5ce67f62e",
+            "md5": "a97534ef8b5ea38b1ee768d657baf502",
+            "size": "808720048"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.4.0.1-archive.tar.xz",
+            "sha256": "c4d7e9d8f976aa866c48c5e186db61bf617805dafe97f1c32277162e719d7e03",
+            "md5": "eb3dc48395cb76ad1a7af114e65faaad",
+            "size": "1022166032"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcublas/windows-x86_64/libcublas-windows-x86_64-13.4.0.1-archive.zip",
+            "sha256": "af2de4aab12ce773f934529877ae444452ddf9a5b1156aa2d7549f0ca39693ea",
+            "md5": "15f431d0e9b2d82d5d400779f05e6c87",
+            "size": "388161049"
+        }
+    },
+    "libcudla": {
+        "name": "cuDLA",
+        "license": "CUDA Toolkit",
+        "license_path": "libcudla/LICENSE.txt",
+        "version": "13.2.75",
+        "linux-sbsa": {
+            "relative_path": "libcudla/linux-sbsa/libcudla-linux-sbsa-13.2.75-archive.tar.xz",
+            "sha256": "99ba5a1d5f781e03b80d00208aa16c21e569f1db2f9b01b3c6b3b921c43610a5",
+            "md5": "8b68d4196d52d863b85a9e1c85e67c0c",
+            "size": "41972"
+        }
+    },
+    "libcufft": {
+        "name": "CUDA cuFFT",
+        "license": "CUDA Toolkit",
+        "license_path": "libcufft/LICENSE.txt",
+        "version": "12.2.0.46",
+        "linux-x86_64": {
+            "relative_path": "libcufft/linux-x86_64/libcufft-linux-x86_64-12.2.0.46-archive.tar.xz",
+            "sha256": "ad001666bce5986cf0244d7795b6ba0164f30a5d4b1b82bbcc5a8d60af05a8b5",
+            "md5": "5b7c67ed94520c1d8b158ab1bbe335a4",
+            "size": "362694912"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcufft/linux-sbsa/libcufft-linux-sbsa-12.2.0.46-archive.tar.xz",
+            "sha256": "8a7b6c1087e640bb072d91cb31c0f8bb9b5b3e7460230c1ecda64ceed3c65776",
+            "md5": "44236635d99f57175670fb441ea59b3f",
+            "size": "363739484"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcufft/windows-x86_64/libcufft-windows-x86_64-12.2.0.46-archive.zip",
+            "sha256": "905cac4d62038f5fe0a2e12f0b6df6fa5ba2341bc34f7f2bf393edb01fe4128b",
+            "md5": "b0bcd154980d479b58d3472cba334554",
+            "size": "216183814"
+        }
+    },
+    "libcufile": {
+        "name": "CUDA cuFile",
+        "license": "CUDA Toolkit",
+        "license_path": "libcufile/LICENSE.txt",
+        "version": "1.17.1.22",
+        "linux-x86_64": {
+            "relative_path": "libcufile/linux-x86_64/libcufile-linux-x86_64-1.17.1.22-archive.tar.xz",
+            "sha256": "f34cf7f5c174a210647e06ac63f708e1b16eedcc30ff1396c4fa7a9da4ab010e",
+            "md5": "6802c5bb7c3fb07a5bdb8d7698979894",
+            "size": "44422908"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcufile/linux-sbsa/libcufile-linux-sbsa-1.17.1.22-archive.tar.xz",
+            "sha256": "bdba10d562831b419d94e52dbac7beec5e2c29b9e2448cb95284b9daa1d362d5",
+            "md5": "e902f50165c425a7121e48eb640c6671",
+            "size": "43999944"
+        }
+    },
+    "libcuobjclient": {
+        "name": "CUDA cuObject Client",
+        "license": "CUDA Toolkit",
+        "license_path": "libcuobjclient/LICENSE.txt",
+        "version": "1.1.1.22",
+        "linux-x86_64": {
+            "relative_path": "libcuobjclient/linux-x86_64/libcuobjclient-linux-x86_64-1.1.1.22-archive.tar.xz",
+            "sha256": "fe6eef6dcf684c5897ce9627d87f741704889027d751fbaf5684fd692e228021",
+            "md5": "08d38ea8a67acf9ac356b8deb59a19c0",
+            "size": "153624"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcuobjclient/linux-sbsa/libcuobjclient-linux-sbsa-1.1.1.22-archive.tar.xz",
+            "sha256": "fbaa4db588dacbfaef0b61b18f561866847f48b08570fd4fd7774913d0e7c15c",
+            "md5": "84ca52da118628990976806031f7c8a5",
+            "size": "152604"
+        }
+    },
+    "libcurand": {
+        "name": "CUDA cuRAND",
+        "license": "CUDA Toolkit",
+        "license_path": "libcurand/LICENSE.txt",
+        "version": "10.4.2.55",
+        "linux-x86_64": {
+            "relative_path": "libcurand/linux-x86_64/libcurand-linux-x86_64-10.4.2.55-archive.tar.xz",
+            "sha256": "78141da80fa96d9e56ff365e402e27d1873068e5e3e0f528e11c7e1a59cf8bc3",
+            "md5": "366f7c812f0471704375fbeff6747449",
+            "size": "86633040"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcurand/linux-sbsa/libcurand-linux-sbsa-10.4.2.55-archive.tar.xz",
+            "sha256": "694f6e67fe63cef8785ab766ce3d29cbe4ce5f1a822a892ad1a6f4e52b44f0c6",
+            "md5": "394499225ab9308fb098e30e9cd59827",
+            "size": "87654360"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcurand/windows-x86_64/libcurand-windows-x86_64-10.4.2.55-archive.zip",
+            "sha256": "517a84d66efc79da6fc0ad37347a1d629b69e82df5f6c26af3969afdbc4e2bfd",
+            "md5": "c32bbc7616565a51328c7ed4380653ea",
+            "size": "55030405"
+        }
+    },
+    "libcusolver": {
+        "name": "CUDA cuSOLVER",
+        "license": "CUDA Toolkit",
+        "license_path": "libcusolver/LICENSE.txt",
+        "version": "12.2.0.1",
+        "linux-x86_64": {
+            "relative_path": "libcusolver/linux-x86_64/libcusolver-linux-x86_64-12.2.0.1-archive.tar.xz",
+            "sha256": "893b5b81527626e96b1adf7d3c6733d39d6e058b250e414bb9ca36c41a8c7081",
+            "md5": "ffdda0c2ee35dac886b79894cbda979f",
+            "size": "290612880"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusolver/linux-sbsa/libcusolver-linux-sbsa-12.2.0.1-archive.tar.xz",
+            "sha256": "6657f5d0aea0d343498bed32eb0da21bb58ad625a32acb616089c10ad2a73662",
+            "md5": "f7207c26fbfbc6023f20797eb8ac826b",
+            "size": "320228836"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusolver/windows-x86_64/libcusolver-windows-x86_64-12.2.0.1-archive.zip",
+            "sha256": "e558137bf62f2f69fed51e93cf11a917e4e2f2a9e5a8ef731840d201a634969c",
+            "md5": "be83436b1eff3e2597602a2c4a54c35e",
+            "size": "216919510"
+        }
+    },
+    "libcusparse": {
+        "name": "CUDA cuSPARSE",
+        "license": "CUDA Toolkit",
+        "license_path": "libcusparse/LICENSE.txt",
+        "version": "12.7.10.1",
+        "linux-x86_64": {
+            "relative_path": "libcusparse/linux-x86_64/libcusparse-linux-x86_64-12.7.10.1-archive.tar.xz",
+            "sha256": "b981186fa16f8187c550331182fd719dd88def0527d461059b5ef58c5788fa9e",
+            "md5": "fb50bbbe374350fe7bb05fa1a16fe297",
+            "size": "286453008"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusparse/linux-sbsa/libcusparse-linux-sbsa-12.7.10.1-archive.tar.xz",
+            "sha256": "3e7f0fe76b72e1499334fb33afb47b028539ff1bb5a660b50b659b1c3520c4a7",
+            "md5": "89601f8de0d696afd50ffb016c0ab22e",
+            "size": "318812700"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusparse/windows-x86_64/libcusparse-windows-x86_64-12.7.10.1-archive.zip",
+            "sha256": "67cb9f7072a6f3271eed12a33e338fcda09a8b1673d061d69f947e66c3fbc541",
+            "md5": "eea14c6e42ea8ee6bdd11d29485149cc",
+            "size": "149126583"
+        }
+    },
+    "libnpp": {
+        "name": "CUDA NPP",
+        "license": "CUDA Toolkit",
+        "license_path": "libnpp/LICENSE.txt",
+        "version": "13.1.0.48",
+        "linux-x86_64": {
+            "relative_path": "libnpp/linux-x86_64/libnpp-linux-x86_64-13.1.0.48-archive.tar.xz",
+            "sha256": "d95ae34b4ba3a85e87ae3161876032ca6c7e1fc073b87520a1d8269cc818d5fe",
+            "md5": "8e7d8337b5c560b1654326cb1fa386bc",
+            "size": "223893788"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnpp/linux-sbsa/libnpp-linux-sbsa-13.1.0.48-archive.tar.xz",
+            "sha256": "d5cd3c697e5027047879c6722789954d2ffe1cc1c8c0e8f37b23f03c602c4453",
+            "md5": "9a176ce1d66e9c85f8e0cc41dfb058ca",
+            "size": "253775368"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnpp/windows-x86_64/libnpp-windows-x86_64-13.1.0.48-archive.zip",
+            "sha256": "0444d4e83ad8d338e5b2ec464a2571162d7f000583570afe4ba184cac9d866c6",
+            "md5": "a7cf9aed71c9a251a9fcc554f6a7db6a",
+            "size": "133157044"
+        }
+    },
+    "libnvfatbin": {
+        "name": "NVIDIA compiler library for fatbin interaction",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvfatbin/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "libnvfatbin/linux-x86_64/libnvfatbin-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "187cc7ed6c3d3408a5ef86418e33097edcf3065abfca49b0fc42fd8255dc5689",
+            "md5": "9e3b74d7fe8d9c1719a704c5f9959227",
+            "size": "951780"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvfatbin/linux-sbsa/libnvfatbin-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "4cff02febea57020b22bcb5412b082ba22e687ed968d12d28b42505719d1f111",
+            "md5": "04d3a9a329be0d891de9d2ca5bfc89d2",
+            "size": "884616"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvfatbin/windows-x86_64/libnvfatbin-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "59017e4ca34eca0d420b83aebba0b04c23d723c6c842095e51df938c81b6090b",
+            "md5": "a01f04deb986b369c52851ac4bcf97a8",
+            "size": "2264723"
+        }
+    },
+    "libnvidia_nscq": {
+        "name": "NVIDIA NSCQ API",
+        "license": "NVIDIA Driver",
+        "license_path": "libnvidia_nscq/LICENSE.txt",
+        "version": "595.58.03",
+        "linux-x86_64": {
+            "relative_path": "libnvidia_nscq/linux-x86_64/libnvidia_nscq-linux-x86_64-595.58.03-archive.tar.xz",
+            "sha256": "1c008787111fc55a7fc1d3521a6d41c2523b8949354e5651eadb4498554e5469",
+            "md5": "5b559a614f2c2c79b6eb796b68b6fb0f",
+            "size": "380652"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvidia_nscq/linux-sbsa/libnvidia_nscq-linux-sbsa-595.58.03-archive.tar.xz",
+            "sha256": "a564cff1fd237031a38886882ce06d53b48750bfa4a18d719e470df9d2aeca0d",
+            "md5": "36760ab91e3de46150ae82acdeb0770e",
+            "size": "350836"
+        }
+    },
+    "libnvjitlink": {
+        "name": "NVIDIA compiler library for JIT LTO functionality",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvjitlink/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "libnvjitlink/linux-x86_64/libnvjitlink-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "75fb264ce48651095972ab3aaaefab0809f69245f859aabbf2113f4c5e01d400",
+            "md5": "a7ad2c7b9be0825705fa0f93ce74ccec",
+            "size": "56221612"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvjitlink/linux-sbsa/libnvjitlink-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "d47a48d4662842d3c6bdd06aeb65d6a9c597be5dbfdf9ea6aece20ed90957183",
+            "md5": "4369068c537a9370fd69dd4bebed010b",
+            "size": "51605832"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvjitlink/windows-x86_64/libnvjitlink-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "ac6e0a7da5e282c80bc0e08bdb3c5ea2d91e1f5998d9caaf2159c15313c80df5",
+            "md5": "35a497f5224374613e004e2f1bb5993f",
+            "size": "271876828"
+        }
+    },
+    "libnvjpeg": {
+        "name": "CUDA nvJPEG",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvjpeg/LICENSE.txt",
+        "version": "13.1.0.48",
+        "linux-x86_64": {
+            "relative_path": "libnvjpeg/linux-x86_64/libnvjpeg-linux-x86_64-13.1.0.48-archive.tar.xz",
+            "sha256": "dde259ec09f408b6e75ead30d85fe6033778a5681d0c38b48a58b89ea9310566",
+            "md5": "47eee6913c4dc449a8c6a7951c7473af",
+            "size": "3605016"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvjpeg/linux-sbsa/libnvjpeg-linux-sbsa-13.1.0.48-archive.tar.xz",
+            "sha256": "5b796f26ec94c2cafadd9e0ce2fb38896e3c2751da26a28a9a49c47184c64e6c",
+            "md5": "6c22c533cf1923bba945969949c01790",
+            "size": "3476884"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvjpeg/windows-x86_64/libnvjpeg-windows-x86_64-13.1.0.48-archive.zip",
+            "sha256": "2fdb78e4a1d4586080f2417ff509de7053230055205720c352c0a083c892de11",
+            "md5": "79deaae466da1b003655236779461066",
+            "size": "3309670"
+        }
+    },
+    "libnvptxcompiler": {
+        "name": "CUDA libnvptxcompiler",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvptxcompiler/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "libnvptxcompiler/linux-x86_64/libnvptxcompiler-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "cff8f57330d2b8fe4d9c1c77924b10a1394a8d4b00a04d8ba9b792a24ccc2821",
+            "md5": "56bd9b824840ea3cbb7a1eec5526058f",
+            "size": "14267276"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvptxcompiler/linux-sbsa/libnvptxcompiler-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "00af94c03b9e941978eb14f8e533224a30c01cd43afbd1db24a730e35843688a",
+            "md5": "a907c79a4f19f93207789991335a68e8",
+            "size": "13622408"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvptxcompiler/windows-x86_64/libnvptxcompiler-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "a0efd198791608914b41cf2760c35542edb999d11b8a051866dfa5b1347dee70",
+            "md5": "8048863da11f841466fcc850c2a18993",
+            "size": "47674115"
+        }
+    },
+    "libnvsdm": {
+        "name": "NVSDM",
+        "license": "NVIDIA Driver",
+        "license_path": "libnvsdm/LICENSE.txt",
+        "version": "595.58.03",
+        "linux-x86_64": {
+            "relative_path": "libnvsdm/linux-x86_64/libnvsdm-linux-x86_64-595.58.03-archive.tar.xz",
+            "sha256": "03d335c052355282e5115d18219b27108d822e5efd8d312e03baebe1bd78e46d",
+            "md5": "cf842f4fa516358988bf2be0655d5004",
+            "size": "508376"
+        }
+    },
+    "libnvvm": {
+        "name": "CUDA NVVM",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvvm/LICENSE.txt",
+        "version": "13.2.78",
+        "linux-x86_64": {
+            "relative_path": "libnvvm/linux-x86_64/libnvvm-linux-x86_64-13.2.78-archive.tar.xz",
+            "sha256": "9c665ebec40d0dec4df1858d5a0129972b00351dd674e783d30405cf712d925d",
+            "md5": "83dfc5eeffc3f156196e733fb47131cb",
+            "size": "45456248"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvvm/linux-sbsa/libnvvm-linux-sbsa-13.2.78-archive.tar.xz",
+            "sha256": "416208460e96932362bb7d703cb174ce819b4bfac4859bc50f54d4f65aba3ff2",
+            "md5": "b732550ee25eab559fe7f828fe196a8e",
+            "size": "40287128"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvvm/windows-x86_64/libnvvm-windows-x86_64-13.2.78-archive.zip",
+            "sha256": "2cbd83a3d8bd594cb53cb1b7d0e129b0931f21915aa61c71c7491374b23e9b62",
+            "md5": "4e6018c57f16bc5fe1c0ee81de24a314",
+            "size": "55236155"
+        }
+    },
+    "mft": {
+        "name": "NVLink 5 MFT",
+        "license": "NVIDIA Proprietary",
+        "license_path": "mft/LICENSE.txt",
+        "version": "4.34.1.12",
+        "linux-x86_64": {
+            "relative_path": "mft/linux-x86_64/mft-linux-x86_64-4.34.1.12-archive.tar.xz",
+            "sha256": "ea780986d5c83f877726c53f29ea5743ea562db0315cad34d645f007c6772fce",
+            "md5": "fe6c133221c8c8bae5521033919b56e0",
+            "size": "47099756"
+        },
+        "linux-sbsa": {
+            "relative_path": "mft/linux-sbsa/mft-linux-sbsa-4.34.1.12-archive.tar.xz",
+            "sha256": "f5cb79bb3f76047b88049d63d91322fa3127b64043dc280877b6c103d47a36c5",
+            "md5": "032caa84c7552e8c24e248b2e290490e",
+            "size": "35489392"
+        }
+    },
+    "mft_autocomplete": {
+        "name": "NVLink 5 MFT AUTOCOMPLETE",
+        "license": "NVIDIA Proprietary",
+        "license_path": "mft_autocomplete/LICENSE.txt",
+        "version": "4.34.1.12",
+        "linux-x86_64": {
+            "relative_path": "mft_autocomplete/linux-x86_64/mft_autocomplete-linux-x86_64-4.34.1.12-archive.tar.xz",
+            "sha256": "a0e13bb581758ed59a0bc67f2f81f985ddbcad39385694679c75e2c34bcbde98",
+            "md5": "530c23ca7aca773eaebde21d6aa65b27",
+            "size": "12172"
+        },
+        "linux-sbsa": {
+            "relative_path": "mft_autocomplete/linux-sbsa/mft_autocomplete-linux-sbsa-4.34.1.12-archive.tar.xz",
+            "sha256": "04e407680854f0cca5d0a4e52170d783ffcdee960f61bb189b6aa8d4c544204b",
+            "md5": "f85b4c2429a6f16a0314fef0caf2d772",
+            "size": "12176"
+        }
+    },
+    "mft_oem": {
+        "name": "NVLink 5 MFT OEM",
+        "license": "NVIDIA Proprietary",
+        "license_path": "mft_oem/LICENSE.txt",
+        "version": "4.34.1.12",
+        "linux-x86_64": {
+            "relative_path": "mft_oem/linux-x86_64/mft_oem-linux-x86_64-4.34.1.12-archive.tar.xz",
+            "sha256": "b61a33188df931ce8f1948e1c62e2ac64958151a9226c584d5526ce82f665403",
+            "md5": "17763d01cd170e14d01f1fec83053d53",
+            "size": "3003264"
+        },
+        "linux-sbsa": {
+            "relative_path": "mft_oem/linux-sbsa/mft_oem-linux-sbsa-4.34.1.12-archive.tar.xz",
+            "sha256": "a5970eb6528e4497fb0c9c4f11fa50ca2c12c4c3e0158ef74db78aec86f2fc19",
+            "md5": "8478b5bfef21fc6b9ed62dc1cf4b4c60",
+            "size": "2471524"
+        }
+    },
+    "nsight_compute": {
+        "name": "Nsight Compute",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_compute/LICENSE.txt",
+        "version": "2026.1.1.2",
+        "linux-x86_64": {
+            "relative_path": "nsight_compute/linux-x86_64/nsight_compute-linux-x86_64-2026.1.1.2-archive.tar.xz",
+            "sha256": "5174e753d25587488cc8f54f01cb182492db824d19653d76bd506472dc3988a9",
+            "md5": "6479a63e60657a64256e3ef6c4b40c36",
+            "size": "337716988"
+        },
+        "linux-sbsa": {
+            "relative_path": "nsight_compute/linux-sbsa/nsight_compute-linux-sbsa-2026.1.1.2-archive.tar.xz",
+            "sha256": "292ece9264461681fea702f88c25e33b40830c9027f2c36ae7e8f8a9e10e3060",
+            "md5": "dcd08d80fb9c69b946250c5e7f965cb1",
+            "size": "162029308"
+        },
+        "windows-x86_64": {
+            "relative_path": "nsight_compute/windows-x86_64/nsight_compute-windows-x86_64-2026.1.1.2-archive.zip",
+            "sha256": "6841ddec64e9269da33e5b6023892b394f31667a2557ddc725305f56e25ab9ca",
+            "md5": "285c6b644db1f1c1166d14a9179b6a78",
+            "size": "421797579"
+        }
+    },
+    "nsight_systems": {
+        "name": "Nsight Systems",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_systems/LICENSE.txt",
+        "version": "2025.6.3.541",
+        "linux-x86_64": {
+            "relative_path": "nsight_systems/linux-x86_64/nsight_systems-linux-x86_64-2025.6.3.541-archive.tar.xz",
+            "sha256": "be1d23614a8336f971ac857484690bd9e28f7459b3058089e0a962f14d106d49",
+            "md5": "e77170faaff80500c8370e5c211bd35f",
+            "size": "1118318016"
+        },
+        "linux-sbsa": {
+            "relative_path": "nsight_systems/linux-sbsa/nsight_systems-linux-sbsa-2025.6.3.541-archive.tar.xz",
+            "sha256": "a464b1767d2920448cf7836a08b490a0b2c58f631aa05e9d05cd1d44bc79bf06",
+            "md5": "effa64c8610915137ce061c505eef14c",
+            "size": "1118672984"
+        },
+        "windows-x86_64": {
+            "relative_path": "nsight_systems/windows-x86_64/nsight_systems-windows-x86_64-2025.6.3.541-archive.zip",
+            "sha256": "9f275edd8ce7e2ed8f7def9b62464b7af628cd6ed3169b822efd3e421550cfa4",
+            "md5": "7dd28635b2e5effa143f39b0341c227b",
+            "size": "531016124"
+        }
+    },
+    "nsight_vse": {
+        "name": "Nsight Visual Studio Edition (VSE)",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_vse/LICENSE.txt",
+        "version": "2026.1.0.25345",
+        "windows-x86_64": {
+            "relative_path": "nsight_vse/windows-x86_64/nsight_vse-windows-x86_64-2026.1.0.25345-archive.zip",
+            "sha256": "4b043b2e79987c342bab231ad98e5b973b360a7d6acb095b9c5a73c5bbd8e22f",
+            "md5": "c3b3c27d8e5a3a9859ed0a41b9ef4817",
+            "size": "81273792"
+        }
+    },
+    "nvidia_driver": {
+        "name": "NVIDIA Linux Driver",
+        "license": "NVIDIA Driver",
+        "license_path": "nvidia_driver/LICENSE.txt",
+        "version": "595.58.03",
+        "linux-x86_64": {
+            "relative_path": "nvidia_driver/linux-x86_64/nvidia_driver-linux-x86_64-595.58.03-archive.tar.xz",
+            "sha256": "b9d37e76ec810456d877ba63cffdc470f0e73f706ebd97a37faee02b7c64f52f",
+            "md5": "7185b510048eb752e0d49aca5e92ebe4",
+            "size": "520211200"
+        },
+        "linux-sbsa": {
+            "relative_path": "nvidia_driver/linux-sbsa/nvidia_driver-linux-sbsa-595.58.03-archive.tar.xz",
+            "sha256": "8d93da9dc25fc64dea72582bf0f0ef1971971783243bd4167215322c2229a303",
+            "md5": "4f02c43e5c3add438fdf6ac8a818faea",
+            "size": "374728672"
+        }
+    },
+    "nvidia_fs": {
+        "name": "NVIDIA filesystem",
+        "license": "CUDA Toolkit",
+        "license_path": "nvidia_fs/LICENSE.txt",
+        "version": "2.28.4",
+        "linux-x86_64": {
+            "relative_path": "nvidia_fs/linux-x86_64/nvidia_fs-linux-x86_64-2.28.4-archive.tar.xz",
+            "sha256": "2429ce146c374ef9ca6582de10f87d713f62aac3b2329d0d12cc4567d8a7ed68",
+            "md5": "f9e6fa7e7b2c0f98b08c7bedde7cb192",
+            "size": "65576"
+        },
+        "linux-sbsa": {
+            "relative_path": "nvidia_fs/linux-sbsa/nvidia_fs-linux-sbsa-2.28.4-archive.tar.xz",
+            "sha256": "1778a01b23fd059ee8ffa8d322f06dad1cba1c773c2773fda3c45a9c9563c40e",
+            "md5": "07c92f0ab79e318fd41da419368662e6",
+            "size": "65608"
+        }
+    },
+    "nvlsm": {
+        "name": "NVLSM SM component",
+        "license": "NVIDIA Proprietary",
+        "license_path": "nvlsm/LICENSE.txt",
+        "version": "2025.10.11",
+        "linux-x86_64": {
+            "relative_path": "nvlsm/linux-x86_64/nvlsm-linux-x86_64-2025.10.11-archive.tar.xz",
+            "sha256": "4952d7a467e1e211e6154fb8c9bd9f69cc6ad6c62907dd96f396ea2038b858d5",
+            "md5": "564709b7f291ad05b58f3dfb9f218b74",
+            "size": "10433000"
+        },
+        "linux-sbsa": {
+            "relative_path": "nvlsm/linux-sbsa/nvlsm-linux-sbsa-2025.10.11-archive.tar.xz",
+            "sha256": "464a9a982da05188628c67198530a12026ca4be4621b77bfc69f6cc0fc028a40",
+            "md5": "79b05327720ab72a0748c0f66dce8b70",
+            "size": "9522724"
+        }
+    },
+    "visual_studio_integration": {
+        "name": "CUDA Visual Studio Integration",
+        "license": "CUDA Toolkit",
+        "license_path": "visual_studio_integration/LICENSE.txt",
+        "version": "13.2.75",
+        "windows-x86_64": {
+            "relative_path": "visual_studio_integration/windows-x86_64/visual_studio_integration-windows-x86_64-13.2.75-archive.zip",
+            "sha256": "f49634b2ad7bfacf255a74ccc814788980ef7a96ecd7a1ede57a4a42996de0df",
+            "md5": "7d79e33b1eeddfc1ef04a229644200d5",
+            "size": "1262906"
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 5ced49991fdc..9cd19ae7695a 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -158,7 +158,7 @@ let
     in
     mkCudaPackages {
       cublasmp = "0.8.1";
-      cuda = "13.2.0";
+      cuda = "13.2.1";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.22.0";
       cudss = "0.6.0";
