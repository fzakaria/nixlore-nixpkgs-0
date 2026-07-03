From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packer: add all official plugins
Date: Fri, 03 Jul 2026 19:16:07 +0000
Message-ID: <538192.patch.ed7c043162eb@nixpkgs.nixlore.dev>
In-Reply-To: <538192@nixpkgs.nixlore.dev>
References: <538192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538192/commits/ed7c043162eb1e423f280d04ff099741b367f5f5
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../packer-plugin-alicloud/package.nix        | 27 +++++++++++++++++++
 .../plugins/packer-plugin-amazon/package.nix  | 27 +++++++++++++++++++
 .../plugins/packer-plugin-ansible/package.nix | 27 +++++++++++++++++++
 .../plugins/packer-plugin-azure/package.nix   | 27 +++++++++++++++++++
 .../plugins/packer-plugin-chef/package.nix    | 27 +++++++++++++++++++
 .../packer-plugin-cloudstack/package.nix      | 27 +++++++++++++++++++
 .../packer-plugin-converge/package.nix        | 27 +++++++++++++++++++
 .../plugins/packer-plugin-docker/package.nix  |  6 ++---
 .../packer-plugin-googlecompute/package.nix   | 27 +++++++++++++++++++
 .../packer-plugin-hashicups/package.nix       | 27 +++++++++++++++++++
 .../packer-plugin-hyperone/package.nix        | 27 +++++++++++++++++++
 .../plugins/packer-plugin-hyperv/package.nix  | 27 +++++++++++++++++++
 .../plugins/packer-plugin-inspec/package.nix  | 27 +++++++++++++++++++
 .../plugins/packer-plugin-jdcloud/package.nix | 27 +++++++++++++++++++
 .../packer-plugin-kubevirt/package.nix        | 27 +++++++++++++++++++
 .../plugins/packer-plugin-lxc/package.nix     | 27 +++++++++++++++++++
 .../plugins/packer-plugin-lxd/package.nix     | 27 +++++++++++++++++++
 .../plugins/packer-plugin-ncloud/package.nix  | 27 +++++++++++++++++++
 .../packer-plugin-oneandone/package.nix       | 27 +++++++++++++++++++
 .../packer-plugin-openstack/package.nix       | 27 +++++++++++++++++++
 .../plugins/packer-plugin-oracle/package.nix  | 27 +++++++++++++++++++
 .../packer-plugin-profitbricks/package.nix    | 27 +++++++++++++++++++
 .../plugins/packer-plugin-proxmox/package.nix | 27 +++++++++++++++++++
 .../plugins/packer-plugin-puppet/package.nix  | 27 +++++++++++++++++++
 .../plugins/packer-plugin-qemu/package.nix    |  6 ++---
 .../plugins/packer-plugin-salt/package.nix    | 27 +++++++++++++++++++
 .../packer-plugin-scaffolding/package.nix     | 27 +++++++++++++++++++
 .../plugins/packer-plugin-sdk/package.nix     | 27 +++++++++++++++++++
 .../packer-plugin-tencentcloud/package.nix    | 27 +++++++++++++++++++
 .../plugins/packer-plugin-triton/package.nix  | 27 +++++++++++++++++++
 .../plugins/packer-plugin-vagrant/package.nix | 27 +++++++++++++++++++
 .../packer-plugin-virtualbox/package.nix      | 27 +++++++++++++++++++
 .../plugins/packer-plugin-yandex/package.nix  | 27 +++++++++++++++++++
 33 files changed, 843 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-alicloud/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-amazon/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-ansible/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-azure/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-chef/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-cloudstack/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-converge/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-googlecompute/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-hashicups/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-hyperone/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-hyperv/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-inspec/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-jdcloud/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-kubevirt/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-lxc/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-lxd/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-ncloud/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-oneandone/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-openstack/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-oracle/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-profitbricks/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-proxmox/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-puppet/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-salt/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-scaffolding/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-sdk/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-tencentcloud/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-triton/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-vagrant/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-virtualbox/package.nix
 create mode 100644 pkgs/by-name/pa/packer/plugins/packer-plugin-yandex/package.nix

diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-alicloud/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-alicloud/package.nix
new file mode 100644
index 000000000000..42d9fcebf8c4
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-alicloud/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-alicloud";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-alicloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ycDGDgLdqCmq41/ApuRecQWSOz+W+QMVDp0f7pWVkPA=";
+  };
+
+  vendorHash = "sha256-TXSFmO2vtcWZ9rGSSen+Qz4rIO1MjiFrRTnNcmmfvs8=";
+
+  meta = {
+    description = "Packer plugin for Alicloud";
+    homepage = "https://github.com/hashicorp/packer-plugin-alicloud";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-amazon/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-amazon/package.nix
new file mode 100644
index 000000000000..20f4244e30f3
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-amazon/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-amazon";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-amazon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wq8Vs9Kuu8WRyt9OkfNnlWO0GDR8cejjBuZgAgKpLVM=";
+  };
+
+  vendorHash = "sha256-18ZbQEhtq7MzNBsWX/+m5NFTWOasXemRRSrpKpZ3y0A=";
+
+  meta = {
+    description = "Packer plugin for Amazon";
+    homepage = "https://github.com/hashicorp/packer-plugin-amazon";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-ansible/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-ansible/package.nix
new file mode 100644
index 000000000000..5c73f7b92945
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-ansible/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-ansible";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-ansible";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1v1d7yAQOy9sE9F1G1uinKNOjddrsxdT9mywht8r14g=";
+  };
+
+  vendorHash = "sha256-s6xZHyDOGNxrGINN11AnM3fspi6gE4RpXocgUJkHScs=";
+
+  meta = {
+    description = "Packer plugin for Ansible";
+    homepage = "https://github.com/hashicorp/packer-plugin-ansible";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-azure/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-azure/package.nix
new file mode 100644
index 000000000000..621ef79e87fe
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-azure/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-azure";
+  version = "2.6.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-azure";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/qPiWEdyIbykDlGeP5UX4WkD7jgka64D3oRPwTLsnKo=";
+  };
+
+  vendorHash = "sha256-Wr+7GFORRzhYmQkgAvGFm7z22n8azaaCZjOcWuvZJ2s=";
+
+  meta = {
+    description = "Packer plugin for Azure";
+    homepage = "https://github.com/hashicorp/packer-plugin-azure";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-chef/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-chef/package.nix
new file mode 100644
index 000000000000..47915f6b5f43
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-chef/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-chef";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-chef";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YZulUoet6GHLQ4Zlf4DGkS9e9SdB1g3Ua/KQRCcQgYg=";
+  };
+
+  vendorHash = "sha256-CQDfUi3wBEh7D7bawmEmRRpKCPXdFpneaIcLwMcZGOY=";
+
+  meta = {
+    description = "Packer plugin for Chef";
+    homepage = "https://github.com/hashicorp/packer-plugin-chef";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-cloudstack/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-cloudstack/package.nix
new file mode 100644
index 000000000000..569d90a8dd0b
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-cloudstack/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-cloudstack";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-cloudstack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uZazRrUcA7w3QzEcyNCJXT0A50Xuq5ZRHEozRmO/oGQ=";
+  };
+
+  vendorHash = "sha256-GP56XVGelgceqy0HM7Hp0Sq1uHGkNwRkoxrhGlE8gl8=";
+
+  meta = {
+    description = "Packer plugin for CloudStack";
+    homepage = "https://github.com/hashicorp/packer-plugin-cloudstack";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-converge/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-converge/package.nix
new file mode 100644
index 000000000000..b128343ea977
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-converge/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-converge";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-converge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZSEguniezoP+yccXBobuzjeOyrKBZ+qjeI2B8CsIyVU=";
+  };
+
+  vendorHash = "sha256-h+BZydIrt1xTXV8JHWItV+zCC6btkbPgJp/JKfwGRfQ=";
+
+  meta = {
+    description = "Packer plugin for Converge";
+    homepage = "https://github.com/hashicorp/packer-plugin-converge";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-docker/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-docker/package.nix
index d1ed5c201dfc..5b2ada8343e5 100644
--- a/pkgs/by-name/pa/packer/plugins/packer-plugin-docker/package.nix
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-docker/package.nix
@@ -7,16 +7,16 @@
 mkPackerPlugin (finalAttrs: {
 
   pname = "packer-plugin-docker";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "packer-plugin-docker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h89FGwUQjTk81CYUe1xmKxSHr1t3wyBg9lHUTqmVym8=";
+    hash = "sha256-rv12zSAH8TbbrRKk1/gd558EYTlBeBdHRMD6OQA6Xrg=";
   };
 
-  vendorHash = "sha256-mvyafYSLi/q7lWorfKc4Gc4oM7yti3v/bLcVnNkH7ZY=";
+  vendorHash = "sha256-He7xU6naVhwSatAntw/BgMIm+3vN5onCbaaH/6XmlIY=";
 
   meta = {
     description = "Packer plugin for Docker";
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-googlecompute/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-googlecompute/package.nix
new file mode 100644
index 000000000000..534ec3f6443a
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-googlecompute/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-googlecompute";
+  version = "1.2.6";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-googlecompute";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c03UZdswKvHJbOWWITX5TQ08jfBfRpri3y2+6wRuXr8=";
+  };
+
+  vendorHash = "sha256-yRDNWloQZVSeGaoKdxgoxN8OCqzOnExNOxXJ7yByd+E=";
+
+  meta = {
+    description = "Packer plugin for Google Compute Engine";
+    homepage = "https://github.com/hashicorp/packer-plugin-googlecompute";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-hashicups/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-hashicups/package.nix
new file mode 100644
index 000000000000..c269760ef0fc
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-hashicups/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-hashicups";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-hashicups";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3SiJDvsSFd0FlEsl9s7kYfcPlJ8ooXY0ykkm3rAIdY0=";
+  };
+
+  vendorHash = "sha256-WwpyDVUz3zOx5KPG98Q3hwLVO0p8wAe7cIV/VjWEImY=";
+
+  meta = {
+    description = "Packer plugin for HashiCups";
+    homepage = "https://github.com/hashicorp/packer-plugin-hashicups";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-hyperone/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-hyperone/package.nix
new file mode 100644
index 000000000000..5b7ebc94fa44
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-hyperone/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-hyperone";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-hyperone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CusY70gsoDFA5K38QEzwCq/lCE8D72iDqNm/0u3kcv4=";
+  };
+
+  vendorHash = "sha256-l71v9ymLio4iHg1AKt6GHXkukmLGTDGXFoEaqf0i54E=";
+
+  meta = {
+    description = "Packer plugin for HyperOne";
+    homepage = "https://github.com/hashicorp/packer-plugin-hyperone";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-hyperv/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-hyperv/package.nix
new file mode 100644
index 000000000000..0895ca91f082
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-hyperv/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-hyperv";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-hyperv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dxwbsdNvzJcqQa2B9cEXwFq3IUIAEeWjoklAKyii64I=";
+  };
+
+  vendorHash = "sha256-J83f4pfD/J2lOZf7Uq01UKckfUmx0D9DRbz9V6ePdjI=";
+
+  meta = {
+    description = "Packer plugin for Hyper-V";
+    homepage = "https://github.com/hashicorp/packer-plugin-hyperv";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-inspec/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-inspec/package.nix
new file mode 100644
index 000000000000..0361b87c6caf
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-inspec/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-inspec";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-inspec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XUzPdKAJQa/hXKlQ66+k+X1bAki3yb1GFBRS6NY/dWU=";
+  };
+
+  vendorHash = "sha256-o2/YgIPqfr1KiZ9jB2C8ZcpfJAcVRNMrEZ8/CEbW0io=";
+
+  meta = {
+    description = "Packer plugin for InSpec";
+    homepage = "https://github.com/hashicorp/packer-plugin-inspec";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-jdcloud/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-jdcloud/package.nix
new file mode 100644
index 000000000000..a67f3e3d3f8f
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-jdcloud/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-jdcloud";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-jdcloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mYU/Gkb2P3OK4f7UP4UfxMadXe+nJ1q44U0ygEcnuuA=";
+  };
+
+  vendorHash = "sha256-+I4P7ILupygb3YrV/Z11PYYnmj0jMNBpo4nfOBqhOEM=";
+
+  meta = {
+    description = "Packer plugin for JDCloud";
+    homepage = "https://github.com/hashicorp/packer-plugin-jdcloud";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-kubevirt/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-kubevirt/package.nix
new file mode 100644
index 000000000000..ac33978b6447
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-kubevirt/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-kubevirt";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-kubevirt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h2XYo7b3+URK2f9zIe4snqW5q6jc4zWssBcOigLtS/g=";
+  };
+
+  vendorHash = "sha256-UT07PiFCr8UyADPbc5I/60/A1KbJ+lZEi23IsBKxueM=";
+
+  meta = {
+    description = "Packer plugin for KubeVirt";
+    homepage = "https://github.com/hashicorp/packer-plugin-kubevirt";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-lxc/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-lxc/package.nix
new file mode 100644
index 000000000000..7ca3f183c5a4
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-lxc/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-lxc";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-lxc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I+rwq8IyqDjr549J5Yo2ZxB+UhiSPPM6wo+auJsLk9c=";
+  };
+
+  vendorHash = "sha256-KSsGU+Ss2+jkCqZExwuCy15r94Ykh7GRaBW46li213I=";
+
+  meta = {
+    description = "Packer plugin for LXC";
+    homepage = "https://github.com/hashicorp/packer-plugin-lxc";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-lxd/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-lxd/package.nix
new file mode 100644
index 000000000000..d6bd4dda40d4
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-lxd/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-lxd";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-lxd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NMTdyxrQtzYJhYaUYbScFGqCkSr23hoyWJk6AVd+sio=";
+  };
+
+  vendorHash = "sha256-db043PTjfoBkmt8b5O8YpQsi1TWvQaWSRiucXSxg3S4=";
+
+  meta = {
+    description = "Packer plugin for LXD";
+    homepage = "https://github.com/hashicorp/packer-plugin-lxd";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-ncloud/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-ncloud/package.nix
new file mode 100644
index 000000000000..4b475ab44e7b
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-ncloud/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-ncloud";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-ncloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y/eagxmVLBi4JviWHRsJmDcCR2droP6Eoo4Z8JiLfUc=";
+  };
+
+  vendorHash = "sha256-jyk11hyZTZMo8aSXc6Ot87eUfkj3qiZPjYOL3D6h9Vs=";
+
+  meta = {
+    description = "Packer plugin for Naver Cloud";
+    homepage = "https://github.com/hashicorp/packer-plugin-ncloud";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-oneandone/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-oneandone/package.nix
new file mode 100644
index 000000000000..99044523777e
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-oneandone/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-oneandone";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-oneandone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H16HxXwVMO3IKncPaK67vuvoePwrvoleB3RyHG61PEw=";
+  };
+
+  vendorHash = "sha256-qTdseoxyLrG21zHp95f+DQ+MfNIbuPMCAoihBv7uRTQ=";
+
+  meta = {
+    description = "Packer plugin for 1&1";
+    homepage = "https://github.com/hashicorp/packer-plugin-oneandone";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-openstack/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-openstack/package.nix
new file mode 100644
index 000000000000..4a5954b8dc4e
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-openstack/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-openstack";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-openstack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U+1JXMGjNe/mA3ut55f0ZshwrmGiEMPxYcH/P7R3seU=";
+  };
+
+  vendorHash = "sha256-UZMxHidxQkJ02P8NB08UO+ArsOMAiEbqf49q5BOVqwc=";
+
+  meta = {
+    description = "Packer plugin for OpenStack";
+    homepage = "https://github.com/hashicorp/packer-plugin-openstack";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-oracle/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-oracle/package.nix
new file mode 100644
index 000000000000..60740c16d475
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-oracle/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-oracle";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-oracle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wSJ+gFS3DDTi77/zRMyficw0xjdOrKMyrcH9lG/RnD0=";
+  };
+
+  vendorHash = "sha256-6owPthxQg7QlPyq7K4VVhna7LgHwgNRoSGUPBNiU0jU=";
+
+  meta = {
+    description = "Packer plugin for Oracle Cloud";
+    homepage = "https://github.com/hashicorp/packer-plugin-oracle";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-profitbricks/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-profitbricks/package.nix
new file mode 100644
index 000000000000..bbc8fd993cc4
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-profitbricks/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-profitbricks";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-profitbricks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-52lZfGIRqhF175TF/VsLrkVlxUNc9qqFrNd7qKPB670=";
+  };
+
+  vendorHash = "sha256-/CbyMclRa6JElOBHpQlqEZohYzDFU1aLPQ1JFX94rBQ=";
+
+  meta = {
+    description = "Packer plugin for ProfitBricks";
+    homepage = "https://github.com/hashicorp/packer-plugin-profitbricks";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-proxmox/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-proxmox/package.nix
new file mode 100644
index 000000000000..9eef614b7d72
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-proxmox/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-proxmox";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-proxmox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5v0Js0CHiJ15kL6RLc7ztWQVpiA49HpWCLsgA26mzmA=";
+  };
+
+  vendorHash = "sha256-T1AA7Wu0xeCXPKT/+Et4jV8V3ga2fXHS2MRw6W4gCHU=";
+
+  meta = {
+    description = "Packer plugin for Proxmox";
+    homepage = "https://github.com/hashicorp/packer-plugin-proxmox";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-puppet/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-puppet/package.nix
new file mode 100644
index 000000000000..05dcc77c221a
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-puppet/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-puppet";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-puppet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qwLq9OVrSyGQdFGhYgzO1x0B7lTVTnDv24wvo1OLlMs=";
+  };
+
+  vendorHash = "sha256-SmOoso0A0w34Tp6LEFOM3pxvJSkMZNi9Wvy5w7s4dc0=";
+
+  meta = {
+    description = "Packer plugin for Puppet";
+    homepage = "https://github.com/hashicorp/packer-plugin-puppet";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-qemu/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-qemu/package.nix
index 40eba546df60..7e23eee12246 100644
--- a/pkgs/by-name/pa/packer/plugins/packer-plugin-qemu/package.nix
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-qemu/package.nix
@@ -7,16 +7,16 @@
 mkPackerPlugin (finalAttrs: {
 
   pname = "packer-plugin-qemu";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "packer-plugin-qemu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ose7ueo9V2zJ5K5yvew9ErTD9lR+rkp1UB/yDi+U+fY=";
+    hash = "sha256-hHAxagcOCgcf5rVdObWlWmKonV5GJDfxzyc1g5hdNnM=";
   };
 
-  vendorHash = "sha256-pgfI/ntG6Fesimw3jk70GP+lBUEUMfq6wbqXx8xCTf0=";
+  vendorHash = "sha256-l7ITkEiyzMnonVqLByQQnwL0idJ3b1lXYU8X6uH+Oqg=";
 
   meta = {
     description = "Packer plugin for QEMU";
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-salt/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-salt/package.nix
new file mode 100644
index 000000000000..987fcc5439a4
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-salt/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-salt";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-salt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l9EY6GFYGh9ZlcX+TPB+5HQ+cXF16NxG0AVTfMzB8Eo=";
+  };
+
+  vendorHash = "sha256-6lL6i8eutpndkoN2h2hverwyXrTu8mxLuSYBoGwWgGU=";
+
+  meta = {
+    description = "Packer plugin for Salt";
+    homepage = "https://github.com/hashicorp/packer-plugin-salt";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-scaffolding/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-scaffolding/package.nix
new file mode 100644
index 000000000000..0d78f7682c17
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-scaffolding/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-scaffolding";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-scaffolding";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PcPOAhUQBCFfa10Itysvyrr1v62+z5OYjQzLC/0wktg=";
+  };
+
+  vendorHash = "sha256-hYvMwLPKD5af1sh0lqJppGoHXhWfFh3I9vUU+4PqTlA=";
+
+  meta = {
+    description = "Packer plugin for scaffolding";
+    homepage = "https://github.com/hashicorp/packer-plugin-scaffolding";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-sdk/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-sdk/package.nix
new file mode 100644
index 000000000000..30011bd8dc49
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-sdk/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-sdk";
+  version = "0.6.9";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-shbo6S45EVH2z/yfTlUdKmzAP5udV5i6zzWmf8dM6Ds=";
+  };
+
+  vendorHash = "sha256-Cp7kpt9Oqp6CR+MnANj+JGj5scZ7d7UrxR2MaGExRXY=";
+
+  meta = {
+    description = "Packer plugin for the Packer SDK";
+    homepage = "https://github.com/hashicorp/packer-plugin-sdk";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-tencentcloud/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-tencentcloud/package.nix
new file mode 100644
index 000000000000..183d5db06d17
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-tencentcloud/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-tencentcloud";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-tencentcloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WFbcHEWsuuAU++2xZYHJU/KiSSQRWXjS2fCED6ixpEs=";
+  };
+
+  vendorHash = "sha256-f33yHGixgWRGFEo3Z7TPcJzsV87fVw13aBJS1fg4Qe8=";
+
+  meta = {
+    description = "Packer plugin for Tencent Cloud";
+    homepage = "https://github.com/hashicorp/packer-plugin-tencentcloud";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-triton/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-triton/package.nix
new file mode 100644
index 000000000000..28d248239eed
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-triton/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-triton";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-triton";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V601v5FGRXA/pAMdRVHVVaH1glJHWkiX5Qtg3ysbbdw=";
+  };
+
+  vendorHash = "sha256-u3ufvGQOg3EEOXFiwZrssyISrH3MS63Cpg/o4QFZGKY=";
+
+  meta = {
+    description = "Packer plugin for Triton";
+    homepage = "https://github.com/hashicorp/packer-plugin-triton";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-vagrant/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-vagrant/package.nix
new file mode 100644
index 000000000000..a357f4ccefc9
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-vagrant/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-vagrant";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-vagrant";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kx6EBekBgYl2hD6rWWDSX9ar5KJjU0voNrbOzotfu5w=";
+  };
+
+  vendorHash = "sha256-49tupxkWxcgBsq186oEm61Suf+eIfB4uT15EetQtmFE=";
+
+  meta = {
+    description = "Packer plugin for Vagrant";
+    homepage = "https://github.com/hashicorp/packer-plugin-vagrant";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-virtualbox/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-virtualbox/package.nix
new file mode 100644
index 000000000000..46d1cf90be0b
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-virtualbox/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-virtualbox";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-virtualbox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SQCkEvc0Bs3PX/QYZDzjNdzkkmJc5XF2RCi/sP22A4E=";
+  };
+
+  vendorHash = "sha256-S7WwlCdMd+m+Y5fgLhSzH4CGPBLBGwJ6KXCqPuYh2ws=";
+
+  meta = {
+    description = "Packer plugin for VirtualBox";
+    homepage = "https://github.com/hashicorp/packer-plugin-virtualbox";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/by-name/pa/packer/plugins/packer-plugin-yandex/package.nix b/pkgs/by-name/pa/packer/plugins/packer-plugin-yandex/package.nix
new file mode 100644
index 000000000000..854d925eb30b
--- /dev/null
+++ b/pkgs/by-name/pa/packer/plugins/packer-plugin-yandex/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  mkPackerPlugin,
+  fetchFromGitHub,
+}:
+
+mkPackerPlugin (finalAttrs: {
+
+  pname = "packer-plugin-yandex";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "hashicorp";
+    repo = "packer-plugin-yandex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MM4GgXiUQMSch1oZfFLE9UHotVOFFvdaSA+QLBPV6ao=";
+  };
+
+  vendorHash = "sha256-7PSzKoa7YA5oyfuHL0Pm7I4DyRv6RAe+LR299nLFm44=";
+
+  meta = {
+    description = "Packer plugin for Yandex Cloud";
+    homepage = "https://github.com/hashicorp/packer-plugin-yandex";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
