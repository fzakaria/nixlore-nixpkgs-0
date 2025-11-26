From: "Bryan A. S." <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop bryanasdev000
Date: Wed, 26 Nov 2025 15:38:46 +0000
Message-ID: <465287.patch.2ab0c48b03b3@nixpkgs.nixlore.dev>
In-Reply-To: <465287@nixpkgs.nixlore.dev>
References: <465287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465287/commits/2ab0c48b03b311eae13fb8abcb1e73c6ea2e3533
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                          | 7 -------
 pkgs/applications/networking/cluster/linkerd/generic.nix | 1 -
 pkgs/by-name/ar/argocd-autopilot/package.nix             | 1 -
 pkgs/by-name/ar/argocd/package.nix                       | 1 -
 pkgs/by-name/aw/awscli2/package.nix                      | 1 -
 pkgs/by-name/ci/cilium-cli/package.nix                   | 1 -
 pkgs/by-name/dd/ddosify/package.nix                      | 2 +-
 pkgs/by-name/fl/fluxcd/package.nix                       | 1 -
 pkgs/by-name/go/gojsontoyaml/package.nix                 | 2 +-
 pkgs/by-name/go/gotify-desktop/package.nix               | 1 -
 pkgs/by-name/hu/hubble/package.nix                       | 1 -
 pkgs/by-name/ic/icoextract/package.nix                   | 1 -
 pkgs/by-name/im/img/package.nix                          | 2 +-
 pkgs/by-name/ir/irpf/package.nix                         | 1 -
 pkgs/by-name/is/istioctl/package.nix                     | 1 -
 pkgs/by-name/jd/jd-diff-patch/package.nix                | 1 -
 pkgs/by-name/ji/jira-cli-go/package.nix                  | 1 -
 pkgs/by-name/jm/jmeter/package.nix                       | 2 +-
 pkgs/by-name/jr/jrnl/package.nix                         | 1 -
 pkgs/by-name/k6/k6/package.nix                           | 1 -
 pkgs/by-name/k9/k9s/package.nix                          | 1 -
 pkgs/by-name/kn/kn/package.nix                           | 2 +-
 pkgs/by-name/ku/kube-capacity/package.nix                | 2 +-
 pkgs/by-name/ku/kubectl-example/package.nix              | 2 +-
 pkgs/by-name/ku/kubeshark/package.nix                    | 1 -
 pkgs/by-name/ku/kubeswitch/package.nix                   | 2 +-
 pkgs/by-name/ky/kyverno/package.nix                      | 2 +-
 pkgs/by-name/md/mdzk/package.nix                         | 1 -
 pkgs/by-name/mi/minio-certgen/package.nix                | 2 +-
 pkgs/by-name/mo/mongodb-compass/package.nix              | 1 -
 pkgs/by-name/mo/mongodb-tools/package.nix                | 1 -
 pkgs/by-name/pg/pgo-client/package.nix                   | 2 +-
 pkgs/by-name/po/popeye/package.nix                       | 2 +-
 pkgs/by-name/ra/rancher/package.nix                      | 2 +-
 pkgs/by-name/sk/skaffold/package.nix                     | 1 -
 pkgs/by-name/tf/tfk8s/package.nix                        | 2 +-
 pkgs/by-name/ve/velero/package.nix                       | 1 -
 pkgs/development/python-modules/fvs/default.nix          | 2 +-
 38 files changed, 15 insertions(+), 44 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fd071e30c7d2..6414b902f62a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3922,13 +3922,6 @@
     matrix = "@brsvh:mozilla.org";
     name = "Burgess Chang";
   };
-  bryanasdev000 = {
-    email = "bryanasdev000@gmail.com";
-    matrix = "@bryanasdev000:matrix.org";
-    github = "bryanasdev000";
-    githubId = 53131727;
-    name = "Bryan Albuquerque";
-  };
   bryango = {
     name = "Bryan Lai";
     email = "bryanlais@gmail.com";
diff --git a/pkgs/applications/networking/cluster/linkerd/generic.nix b/pkgs/applications/networking/cluster/linkerd/generic.nix
index 20f07da27e2b..be21cfd10f3b 100644
--- a/pkgs/applications/networking/cluster/linkerd/generic.nix
+++ b/pkgs/applications/networking/cluster/linkerd/generic.nix
@@ -69,7 +69,6 @@ buildGoModule rec {
     homepage = "https://linkerd.io/";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      bryanasdev000
       Gonzih
     ];
   };
diff --git a/pkgs/by-name/ar/argocd-autopilot/package.nix b/pkgs/by-name/ar/argocd-autopilot/package.nix
index 6a4ff5e379b7..8965fa56c24e 100644
--- a/pkgs/by-name/ar/argocd-autopilot/package.nix
+++ b/pkgs/by-name/ar/argocd-autopilot/package.nix
@@ -58,7 +58,6 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       sagikazarmark
-      bryanasdev000
     ];
   };
 }
diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index a5569cc2e9d2..45ea37d35d49 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -108,7 +108,6 @@ buildGoModule rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       shahrukh330
-      bryanasdev000
       qjoly
       FKouhai
     ];
diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index c6bac261b91a..2e25db120539 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -210,7 +210,6 @@ py.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       bhipple
       davegallant
-      bryanasdev000
       devusb
       anthonyroussel
     ];
diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
index 950f2384ae0d..c151b4b6c290 100644
--- a/pkgs/by-name/ci/cilium-cli/package.nix
+++ b/pkgs/by-name/ci/cilium-cli/package.nix
@@ -54,7 +54,6 @@ buildGoModule rec {
     changelog = "https://github.com/cilium/cilium-cli/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       humancalico
       qjoly
       ryan4yin
diff --git a/pkgs/by-name/dd/ddosify/package.nix b/pkgs/by-name/dd/ddosify/package.nix
index d94b7f286067..36ee53796959 100644
--- a/pkgs/by-name/dd/ddosify/package.nix
+++ b/pkgs/by-name/dd/ddosify/package.nix
@@ -43,6 +43,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://ddosify.com/";
     changelog = "https://github.com/ddosify/ddosify/releases/tag/selfhosted-${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 868e15d61d4c..ba8450d8ec58 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -78,7 +78,6 @@ buildGoModule rec {
     homepage = "https://fluxcd.io";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       jlesquembre
       ryan4yin
     ];
diff --git a/pkgs/by-name/go/gojsontoyaml/package.nix b/pkgs/by-name/go/gojsontoyaml/package.nix
index 3057639d858d..306e1a2392b8 100644
--- a/pkgs/by-name/go/gojsontoyaml/package.nix
+++ b/pkgs/by-name/go/gojsontoyaml/package.nix
@@ -22,6 +22,6 @@ buildGoModule rec {
     mainProgram = "gojsontoyaml";
     homepage = "https://github.com/brancz/gojsontoyaml";
     license = licenses.mit;
-    maintainers = [ maintainers.bryanasdev000 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/go/gotify-desktop/package.nix b/pkgs/by-name/go/gotify-desktop/package.nix
index ff63038ac4ba..2a0dc2080150 100644
--- a/pkgs/by-name/go/gotify-desktop/package.nix
+++ b/pkgs/by-name/go/gotify-desktop/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/desbma/gotify-desktop";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      bryanasdev000
       genofire
     ];
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/by-name/hu/hubble/package.nix b/pkgs/by-name/hu/hubble/package.nix
index acdaa3c222dd..674e29e8399d 100644
--- a/pkgs/by-name/hu/hubble/package.nix
+++ b/pkgs/by-name/hu/hubble/package.nix
@@ -52,7 +52,6 @@ buildGo124Module rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       humancalico
-      bryanasdev000
       FKouhai
     ];
     mainProgram = "hubble";
diff --git a/pkgs/by-name/ic/icoextract/package.nix b/pkgs/by-name/ic/icoextract/package.nix
index e1145478497c..279bb5f4f757 100644
--- a/pkgs/by-name/ic/icoextract/package.nix
+++ b/pkgs/by-name/ic/icoextract/package.nix
@@ -38,7 +38,6 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/jlu5/icoextract/blob/${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       donovanglover
     ];
     mainProgram = "icoextract";
diff --git a/pkgs/by-name/im/img/package.nix b/pkgs/by-name/im/img/package.nix
index df13d941e676..665b0047e5e8 100644
--- a/pkgs/by-name/im/img/package.nix
+++ b/pkgs/by-name/im/img/package.nix
@@ -52,6 +52,6 @@ buildGoModule rec {
     mainProgram = "img";
     license = licenses.mit;
     homepage = "https://github.com/genuinetools/img";
-    maintainers = with maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ir/irpf/package.nix b/pkgs/by-name/ir/irpf/package.nix
index b732787210f1..041971b426f0 100644
--- a/pkgs/by-name/ir/irpf/package.nix
+++ b/pkgs/by-name/ir/irpf/package.nix
@@ -91,7 +91,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     maintainers = with maintainers; [
       atila
-      bryanasdev000
     ];
     mainProgram = "irpf";
   };
diff --git a/pkgs/by-name/is/istioctl/package.nix b/pkgs/by-name/is/istioctl/package.nix
index 5ee989bdabda..57cd93d232d2 100644
--- a/pkgs/by-name/is/istioctl/package.nix
+++ b/pkgs/by-name/is/istioctl/package.nix
@@ -55,7 +55,6 @@ buildGoModule rec {
     homepage = "https://istio.io/latest/docs/reference/commands/istioctl";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      bryanasdev000
       veehaitch
       ryan4yin
     ];
diff --git a/pkgs/by-name/jd/jd-diff-patch/package.nix b/pkgs/by-name/jd/jd-diff-patch/package.nix
index efba04a99fef..2fbec7493657 100644
--- a/pkgs/by-name/jd/jd-diff-patch/package.nix
+++ b/pkgs/by-name/jd/jd-diff-patch/package.nix
@@ -30,7 +30,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/josephburnett/jd";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       juliusfreudenberger
     ];
     mainProgram = "jd";
diff --git a/pkgs/by-name/ji/jira-cli-go/package.nix b/pkgs/by-name/ji/jira-cli-go/package.nix
index e291dd7eb06d..8cf5d92f4bcc 100644
--- a/pkgs/by-name/ji/jira-cli-go/package.nix
+++ b/pkgs/by-name/ji/jira-cli-go/package.nix
@@ -66,7 +66,6 @@ buildGoModule rec {
     changelog = "https://github.com/ankitpokhrel/jira-cli/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       anthonyroussel
     ];
     mainProgram = "jira";
diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
index 1ada5a951ccb..1f73b1966c23 100644
--- a/pkgs/by-name/jm/jmeter/package.nix
+++ b/pkgs/by-name/jm/jmeter/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
       Applications but has since expanded to other test functions.
     '';
     license = licenses.asl20;
-    maintainers = [ maintainers.bryanasdev000 ];
+    maintainers = [ ];
     priority = 1;
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index 61e8e125b430..d83601ab2173 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -67,7 +67,6 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/jrnl-org/jrnl/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       zalakain
     ];
     mainProgram = "jrnl";
diff --git a/pkgs/by-name/k6/k6/package.nix b/pkgs/by-name/k6/k6/package.nix
index 20f07c5f62e6..561c26574b3c 100644
--- a/pkgs/by-name/k6/k6/package.nix
+++ b/pkgs/by-name/k6/k6/package.nix
@@ -43,7 +43,6 @@ buildGoModule rec {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       offline
-      bryanasdev000
       kashw2
     ];
   };
diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index ea3b978a5f11..13b62a2afc07 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -75,7 +75,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       Gonzih
       markus1189
-      bryanasdev000
       qjoly
       devusb
       ryan4yin
diff --git a/pkgs/by-name/kn/kn/package.nix b/pkgs/by-name/kn/kn/package.nix
index 06ba0767ede1..b1b4ea590546 100644
--- a/pkgs/by-name/kn/kn/package.nix
+++ b/pkgs/by-name/kn/kn/package.nix
@@ -50,6 +50,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/knative/client";
     changelog = "https://github.com/knative/client/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ku/kube-capacity/package.nix b/pkgs/by-name/ku/kube-capacity/package.nix
index bf35827a8565..ba4b518a80d3 100644
--- a/pkgs/by-name/ku/kube-capacity/package.nix
+++ b/pkgs/by-name/ku/kube-capacity/package.nix
@@ -23,6 +23,6 @@ buildGoModule rec {
     homepage = "https://github.com/robscott/kube-capacity";
     changelog = "https://github.com/robscott/kube-capacity/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.bryanasdev000 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ku/kubectl-example/package.nix b/pkgs/by-name/ku/kubectl-example/package.nix
index 4eda8e132611..66b21823db00 100644
--- a/pkgs/by-name/ku/kubectl-example/package.nix
+++ b/pkgs/by-name/ku/kubectl-example/package.nix
@@ -23,6 +23,6 @@ buildGoModule rec {
     homepage = "https://github.com/seredot/kubectl-example";
     changelog = "https://github.com/seredot/kubectl-example/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.bryanasdev000 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ku/kubeshark/package.nix b/pkgs/by-name/ku/kubeshark/package.nix
index 381563e7533b..fd6d02071437 100644
--- a/pkgs/by-name/ku/kubeshark/package.nix
+++ b/pkgs/by-name/ku/kubeshark/package.nix
@@ -71,7 +71,6 @@ buildGoModule rec {
       capturing, dissecting and monitoring all traffic and payloads going in, out and across containers, pods, nodes and clusters.
     '';
     maintainers = with lib.maintainers; [
-      bryanasdev000
       qjoly
     ];
   };
diff --git a/pkgs/by-name/ku/kubeswitch/package.nix b/pkgs/by-name/ku/kubeswitch/package.nix
index e87c44dbc967..d38ce029a82e 100644
--- a/pkgs/by-name/ku/kubeswitch/package.nix
+++ b/pkgs/by-name/ku/kubeswitch/package.nix
@@ -46,7 +46,7 @@ buildGoModule rec {
     description = "Kubectx for operators, a drop-in replacement for kubectx";
     license = lib.licenses.asl20;
     homepage = "https://github.com/danielfoehrKn/kubeswitch";
-    maintainers = with lib.maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
     mainProgram = "switcher";
   };
 }
diff --git a/pkgs/by-name/ky/kyverno/package.nix b/pkgs/by-name/ky/kyverno/package.nix
index 7dc282d4edad..367aa32026af 100644
--- a/pkgs/by-name/ky/kyverno/package.nix
+++ b/pkgs/by-name/ky/kyverno/package.nix
@@ -56,6 +56,6 @@ buildGoModule rec {
     homepage = "https://kyverno.io/";
     changelog = "https://github.com/kyverno/kyverno/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/md/mdzk/package.nix b/pkgs/by-name/md/mdzk/package.nix
index fe8a4deec689..ec6d6ff32403 100644
--- a/pkgs/by-name/md/mdzk/package.nix
+++ b/pkgs/by-name/md/mdzk/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/mdzk-rs/mdzk/blob/main/CHANGELOG.md";
     license = licenses.mpl20;
     maintainers = with maintainers; [
-      bryanasdev000
       ratsclub
     ];
     mainProgram = "mdzk";
diff --git a/pkgs/by-name/mi/minio-certgen/package.nix b/pkgs/by-name/mi/minio-certgen/package.nix
index 05e0c8b784c3..7c115585ac32 100644
--- a/pkgs/by-name/mi/minio-certgen/package.nix
+++ b/pkgs/by-name/mi/minio-certgen/package.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     description = "Simple Minio tool to generate self-signed certificates, and provides SAN certificates with DNS and IP entries";
     downloadPage = "https://github.com/minio/certgen";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
     mainProgram = "certgen";
   };
 }
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index b310b2711332..90a203a609f4 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -179,7 +179,6 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "mongodb-compass";
     maintainers = with lib.maintainers; [
-      bryanasdev000
       friedow
       iamanaws
     ];
diff --git a/pkgs/by-name/mo/mongodb-tools/package.nix b/pkgs/by-name/mo/mongodb-tools/package.nix
index bd10ffdca620..a6c9ffaa004d 100644
--- a/pkgs/by-name/mo/mongodb-tools/package.nix
+++ b/pkgs/by-name/mo/mongodb-tools/package.nix
@@ -60,7 +60,6 @@ buildGoModule rec {
     description = "Tools for the MongoDB";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       iamanaws
     ];
   };
diff --git a/pkgs/by-name/pg/pgo-client/package.nix b/pkgs/by-name/pg/pgo-client/package.nix
index 32a8b6358058..5bb214b3f6cf 100644
--- a/pkgs/by-name/pg/pgo-client/package.nix
+++ b/pkgs/by-name/pg/pgo-client/package.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
     homepage = "https://github.com/CrunchyData/postgres-operator";
     changelog = "https://github.com/CrunchyData/postgres-operator/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.bryanasdev000 ];
+    maintainers = [ ];
     mainProgram = "pgo";
   };
 }
diff --git a/pkgs/by-name/po/popeye/package.nix b/pkgs/by-name/po/popeye/package.nix
index c1ab4467e016..4c8c313895a8 100644
--- a/pkgs/by-name/po/popeye/package.nix
+++ b/pkgs/by-name/po/popeye/package.nix
@@ -46,6 +46,6 @@ buildGoModule rec {
     homepage = "https://github.com/derailed/popeye";
     changelog = "https://github.com/derailed/popeye/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.bryanasdev000 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ra/rancher/package.nix b/pkgs/by-name/ra/rancher/package.nix
index df7c7b9e62d5..d7204ead5335 100644
--- a/pkgs/by-name/ra/rancher/package.nix
+++ b/pkgs/by-name/ra/rancher/package.nix
@@ -41,6 +41,6 @@ buildGoModule rec {
     mainProgram = "rancher";
     homepage = "https://github.com/rancher/cli";
     license = licenses.asl20;
-    maintainers = with maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sk/skaffold/package.nix b/pkgs/by-name/sk/skaffold/package.nix
index 96767292a646..8ea3894fcc1f 100644
--- a/pkgs/by-name/sk/skaffold/package.nix
+++ b/pkgs/by-name/sk/skaffold/package.nix
@@ -65,7 +65,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       vdemeester
-      bryanasdev000
     ];
   };
 }
diff --git a/pkgs/by-name/tf/tfk8s/package.nix b/pkgs/by-name/tf/tfk8s/package.nix
index bbf820716b88..f50247362bf3 100644
--- a/pkgs/by-name/tf/tfk8s/package.nix
+++ b/pkgs/by-name/tf/tfk8s/package.nix
@@ -48,7 +48,7 @@ buildGoModule rec {
       * Strip out server side fields when piping kubectl get $R -o yaml | tfk8s --strip
     '';
     homepage = "https://github.com/jrhouston/tfk8s/";
-    maintainers = with maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
     mainProgram = "tfk8s";
   };
 }
diff --git a/pkgs/by-name/ve/velero/package.nix b/pkgs/by-name/ve/velero/package.nix
index 433196cdd82e..ea56b5cdaddc 100644
--- a/pkgs/by-name/ve/velero/package.nix
+++ b/pkgs/by-name/ve/velero/package.nix
@@ -55,7 +55,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       mbode
-      bryanasdev000
     ];
   };
 })
diff --git a/pkgs/development/python-modules/fvs/default.nix b/pkgs/development/python-modules/fvs/default.nix
index 5298a51a8440..be14a7e56490 100644
--- a/pkgs/development/python-modules/fvs/default.nix
+++ b/pkgs/development/python-modules/fvs/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     mainProgram = "fvs";
     homepage = "https://github.com/mirkobrombin/FVS";
     license = licenses.mit;
-    maintainers = with maintainers; [ bryanasdev000 ];
+    maintainers = [ ];
   };
 }
