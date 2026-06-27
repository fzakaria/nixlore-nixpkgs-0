From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] festival: add festvox voices
Date: Sat, 27 Jun 2026 18:35:57 +0000
Message-ID: <536089.patch.9c71db8a1bf3@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/9c71db8a1bf3582c90e226c5f9ceeb2d43f2d3ab
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 .../voices/cmu_indic_ben_rm_cg/default.nix    | 24 +++++++++++++
 .../voices/cmu_indic_guj_ad_cg/default.nix    | 24 +++++++++++++
 .../voices/cmu_indic_guj_dp_cg/default.nix    | 24 +++++++++++++
 .../voices/cmu_indic_guj_kt_cg/default.nix    | 24 +++++++++++++
 .../voices/cmu_indic_hin_ab_cg/default.nix    | 24 +++++++++++++
 .../voices/cmu_indic_kan_plv_cg/default.nix   | 24 +++++++++++++
 .../voices/cmu_indic_mar_aup_cg/default.nix   | 24 +++++++++++++
 .../voices/cmu_indic_mar_slp_cg/default.nix   | 24 +++++++++++++
 .../voices/cmu_indic_pan_amp_cg/default.nix   | 24 +++++++++++++
 .../voices/cmu_indic_tam_sdr_cg/default.nix   | 24 +++++++++++++
 .../voices/cmu_indic_tel_kpn_cg/default.nix   | 24 +++++++++++++
 .../voices/cmu_indic_tel_sk_cg/default.nix    | 24 +++++++++++++
 .../voices/cmu_indic_tel_ss_cg/default.nix    | 24 +++++++++++++
 .../festival/voices/cmu_us_aew_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_ahw_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_aup_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_awb_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_axb_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_bdl_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_clb_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_eey_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_fem_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_gka_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_jmk_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_ksp_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_ljm_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_lnh_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_rms_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_rxr_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_slp_cg/default.nix | 24 +++++++++++++
 .../festival/voices/cmu_us_slt_cg/default.nix | 24 +++++++++++++
 pkgs/by-name/fe/festival/voices/default.nix   | 35 +++++++++++++++++++
 .../festival/voices/kal_diphone/default.nix   | 24 +++++++++++++
 .../festival/voices/rab_diphone/default.nix   | 24 +++++++++++++
 34 files changed, 827 insertions(+)
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_ben_rm_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_guj_ad_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_guj_dp_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_guj_kt_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_hin_ab_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_kan_plv_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_mar_aup_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_mar_slp_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_pan_amp_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_tam_sdr_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_tel_kpn_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_tel_sk_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_indic_tel_ss_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_aew_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_ahw_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_aup_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_awb_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_axb_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_bdl_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_clb_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_eey_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_fem_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_gka_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_jmk_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_ksp_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_ljm_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_lnh_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_rms_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_rxr_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_slp_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/cmu_us_slt_cg/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/kal_diphone/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/rab_diphone/default.nix

diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_ben_rm_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_ben_rm_cg/default.nix
new file mode 100644
index 000000000000..b9d5178442aa
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_ben_rm_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-ben-rm-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-VuIUTV7tbImkUXie9/NzRt01Hv27hqD6ZQQyoZsHNn8=";
+  };
+
+  passthru.voiceName = "cmu_indic_ben_rm_cg";
+
+  meta = with lib; {
+    description = "Festival Bengali voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_guj_ad_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_guj_ad_cg/default.nix
new file mode 100644
index 000000000000..b1bae4f75b07
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_guj_ad_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-guj-ad-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-SgrC0bFc1BEIvoA+I/EZEb6VO1BzOEio5nQoxkLgK6k=";
+  };
+
+  passthru.voiceName = "cmu_indic_guj_ad_cg";
+
+  meta = with lib; {
+    description = "Festival Gujarati voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_guj_dp_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_guj_dp_cg/default.nix
new file mode 100644
index 000000000000..2831963b08cd
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_guj_dp_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-guj-dp-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-Gk4X1n21Cm2B94YLZKzI1BJF9vdjzP9Mk4armumSORA=";
+  };
+
+  passthru.voiceName = "cmu_indic_guj_dp_cg";
+
+  meta = with lib; {
+    description = "Festival Gujarati voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_guj_kt_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_guj_kt_cg/default.nix
new file mode 100644
index 000000000000..ef3144b47cc5
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_guj_kt_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-guj-kt-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-ZmAX2NZHN8T9cLcqts+Eb9jhPeKQpbpJS9Fpckmhbp0=";
+  };
+
+  passthru.voiceName = "cmu_indic_guj_kt_cg";
+
+  meta = with lib; {
+    description = "Festival Gujarati voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_hin_ab_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_hin_ab_cg/default.nix
new file mode 100644
index 000000000000..4ae0d6d6c033
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_hin_ab_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-hin-ab-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-YDGOFg2ZTVF0FozJRGfHdt6BQm+RxPgAMgbP+VPLeb0=";
+  };
+
+  passthru.voiceName = "cmu_indic_hin_ab_cg";
+
+  meta = with lib; {
+    description = "Festival Hindi voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_kan_plv_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_kan_plv_cg/default.nix
new file mode 100644
index 000000000000..b7c3cc780ff9
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_kan_plv_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-kan-plv-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-2H9Oo0LnyzfpDd9J3eN/GcFHCzxaCdAM7zISEIEHyzE=";
+  };
+
+  passthru.voiceName = "cmu_indic_kan_plv_cg";
+
+  meta = with lib; {
+    description = "Festival Kannada voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_mar_aup_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_mar_aup_cg/default.nix
new file mode 100644
index 000000000000..c99a0e3ad8e4
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_mar_aup_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-mar-aup-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-DHUJIDSD/JfAS2cBJ7IMLVFyOzoWUXEk4i0JXzecyn8=";
+  };
+
+  passthru.voiceName = "cmu_indic_mar_aup_cg";
+
+  meta = with lib; {
+    description = "Festival Marathi voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_mar_slp_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_mar_slp_cg/default.nix
new file mode 100644
index 000000000000..9e7e2a43eec0
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_mar_slp_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-mar-slp-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-875yQdNdseGNZS4s+ky2m64DjD0hxZ7TzjZUh4lPDUY=";
+  };
+
+  passthru.voiceName = "cmu_indic_mar_slp_cg";
+
+  meta = with lib; {
+    description = "Festival Marathi voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_pan_amp_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_pan_amp_cg/default.nix
new file mode 100644
index 000000000000..4f7c5bef77ff
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_pan_amp_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-pan-amp-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-8ekjjGuGRqKiUquFX1dzyOvfiz35CeC75Kmde4MKTz4=";
+  };
+
+  passthru.voiceName = "cmu_indic_pan_amp_cg";
+
+  meta = with lib; {
+    description = "Festival Punjabi voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_tam_sdr_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_tam_sdr_cg/default.nix
new file mode 100644
index 000000000000..cdd4f6d1e667
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_tam_sdr_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-tam-sdr-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-mkwIjOO9vxeGfV35GPw4aFlwYTgK6Nr4ls6Z0zcj5XA=";
+  };
+
+  passthru.voiceName = "cmu_indic_tam_sdr_cg";
+
+  meta = with lib; {
+    description = "Festival Tamil voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_tel_kpn_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_tel_kpn_cg/default.nix
new file mode 100644
index 000000000000..7dbceab03238
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_tel_kpn_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-tel-kpn-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-Q61wCoKicFMN2kT9SomzRCnDdyPN3hMPrs5IEXI/9ys=";
+  };
+
+  passthru.voiceName = "cmu_indic_tel_kpn_cg";
+
+  meta = with lib; {
+    description = "Festival Telugu voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_tel_sk_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_tel_sk_cg/default.nix
new file mode 100644
index 000000000000..f58e99ace6b2
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_tel_sk_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-tel-sk-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-DuEC6Ak6VJFx9eT/gm6/P56vhOfUMll3fjjK/kxLbuo=";
+  };
+
+  passthru.voiceName = "cmu_indic_tel_sk_cg";
+
+  meta = with lib; {
+    description = "Festival Telugu voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_indic_tel_ss_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_indic_tel_ss_cg/default.nix
new file mode 100644
index 000000000000..43b0aaeb7f09
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_indic_tel_ss_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-indic-tel-ss-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-suVspHIuPQJdgx/R7vZ5/78A/hZbaKRKVZYyFBH/ofA=";
+  };
+
+  passthru.voiceName = "cmu_indic_tel_ss_cg";
+
+  meta = with lib; {
+    description = "Festival Telugu voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_aew_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_aew_cg/default.nix
new file mode 100644
index 000000000000..155cb97cabee
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_aew_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-aew-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-XZVVWAuVMk+nNLd3HJXc7UTnkDUQNYSB0k5P5clhERw=";
+  };
+
+  passthru.voiceName = "cmu_us_aew_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_ahw_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_ahw_cg/default.nix
new file mode 100644
index 000000000000..a10cc7f89aba
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_ahw_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-ahw-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-kGSSR4vYa1IB9y/+cBJ5uYs7qUrnSBag1/K6ILwrW/c=";
+  };
+
+  passthru.voiceName = "cmu_us_ahw_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_aup_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_aup_cg/default.nix
new file mode 100644
index 000000000000..550667f73dd4
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_aup_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-aup-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-RVR24cUkbZCqwJCgavpaTpDIAa66zm/jV5AMjglb6CY=";
+  };
+
+  passthru.voiceName = "cmu_us_aup_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_awb_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_awb_cg/default.nix
new file mode 100644
index 000000000000..cd7cba43256e
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_awb_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-awb-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-sq29/toMuiibtNpo3RQRTT6z5/cgScyNLL37LfOfaTQ=";
+  };
+
+  passthru.voiceName = "cmu_us_awb_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_axb_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_axb_cg/default.nix
new file mode 100644
index 000000000000..4514f24b5341
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_axb_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-axb-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-FyyCbfnI9J7LA/mXdJsgeiPehnjc8TcGcJEEwsWX6/s=";
+  };
+
+  passthru.voiceName = "cmu_us_axb_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_bdl_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_bdl_cg/default.nix
new file mode 100644
index 000000000000..0341b5875bce
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_bdl_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-bdl-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-HcZ5KvniwWYKRv5JmqZ69K/6ZloL3AggfMEXGbqmL20=";
+  };
+
+  passthru.voiceName = "cmu_us_bdl_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_clb_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_clb_cg/default.nix
new file mode 100644
index 000000000000..379694a94b0f
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_clb_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-clb-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-EcgtHBjOPbb7Ecp4jMXYT2n5NGr/d8dJX1AAXWsEIUg=";
+  };
+
+  passthru.voiceName = "cmu_us_clb_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_eey_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_eey_cg/default.nix
new file mode 100644
index 000000000000..0e2f79766991
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_eey_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-eey-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-r4WQ98G6fV26Iv9Swwp7s/VVkuq8qWFc1xL6Taj4PhM=";
+  };
+
+  passthru.voiceName = "cmu_us_eey_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_fem_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_fem_cg/default.nix
new file mode 100644
index 000000000000..1624c8c9c746
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_fem_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-fem-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-+HiMKvSDi7kOCoWfONpmyVlhvf8lcgAdWgGaISfHQwY=";
+  };
+
+  passthru.voiceName = "cmu_us_fem_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_gka_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_gka_cg/default.nix
new file mode 100644
index 000000000000..88c6291f20df
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_gka_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-gka-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-R88hqWrfytOYvSi00lSEk6IFX3XlPPcTRO7zrrwDq1k=";
+  };
+
+  passthru.voiceName = "cmu_us_gka_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_jmk_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_jmk_cg/default.nix
new file mode 100644
index 000000000000..055565e94c77
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_jmk_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-jmk-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-cR2ziLxQAzHP2oakanIZPKHiydx9XvFt/IaCfkmZRvI=";
+  };
+
+  passthru.voiceName = "cmu_us_jmk_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_ksp_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_ksp_cg/default.nix
new file mode 100644
index 000000000000..72a6d9d2095a
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_ksp_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-ksp-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-O4CYrDCZXOJF1RjFuP7oJZF0KMs+vgQJoLQVyRm9018=";
+  };
+
+  passthru.voiceName = "cmu_us_ksp_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_ljm_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_ljm_cg/default.nix
new file mode 100644
index 000000000000..55068f4238cd
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_ljm_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-ljm-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-rsBiw9DDBxndfj6e5MQny6rV5HVQ4ory6fFRpB3K2FI=";
+  };
+
+  passthru.voiceName = "cmu_us_ljm_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_lnh_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_lnh_cg/default.nix
new file mode 100644
index 000000000000..16f2dbdcbe9a
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_lnh_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-lnh-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-7OgfQjef66TDkq1yP7aDdK/5zXj1fPYp9iSwvQySjQg=";
+  };
+
+  passthru.voiceName = "cmu_us_lnh_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_rms_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_rms_cg/default.nix
new file mode 100644
index 000000000000..ff8bdd869d32
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_rms_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-rms-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-MWevo6b/tbvDBclKHmtnHkB4Ooekk3L84ExUlChyxCE=";
+  };
+
+  passthru.voiceName = "cmu_us_rms_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_rxr_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_rxr_cg/default.nix
new file mode 100644
index 000000000000..2fd058e1b4a1
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_rxr_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-rxr-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-vzYrbycLGkx2vpgcPovYYvuxemTpceW0qE2XDtXs7EI=";
+  };
+
+  passthru.voiceName = "cmu_us_rxr_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_slp_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_slp_cg/default.nix
new file mode 100644
index 000000000000..9266febc8531
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_slp_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-slp-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-8djmAcljHft/i9BcNB2fzoiZ3JVH7ZplLI3tarhU3po=";
+  };
+
+  passthru.voiceName = "cmu_us_slp_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/cmu_us_slt_cg/default.nix b/pkgs/by-name/fe/festival/voices/cmu_us_slt_cg/default.nix
new file mode 100644
index 000000000000..ab35bb9ade25
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/cmu_us_slt_cg/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-cmu-us-slt-cg";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_${finalAttrs.passthru.voiceName}.tar.gz";
+    hash = "sha256-eMuT42GrAW/SODPFaFPd8h4vE1YxD1Tu0cCal1XOn0M=";
+  };
+
+  passthru.voiceName = "cmu_us_slt_cg";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/default.nix b/pkgs/by-name/fe/festival/voices/default.nix
index 74a2e1185d9c..6ad64ba86004 100644
--- a/pkgs/by-name/fe/festival/voices/default.nix
+++ b/pkgs/by-name/fe/festival/voices/default.nix
@@ -13,4 +13,39 @@ lib.makeScope newScope (self: {
   # All voices must have the same name as in festival
   # echo '(mapcar (lambda (v) (format t "%s\n" v)) (voice.list))' | festival 2>/dev/null | grep -E '^[a-zA-Z0-9_]+$'
 
+  # keep-sorted start case=no numeric=yes
+  cmu_indic_ben_rm_cg = self.callPackage ./cmu_indic_ben_rm_cg { };
+  cmu_indic_guj_ad_cg = self.callPackage ./cmu_indic_guj_ad_cg { };
+  cmu_indic_guj_dp_cg = self.callPackage ./cmu_indic_guj_dp_cg { };
+  cmu_indic_guj_kt_cg = self.callPackage ./cmu_indic_guj_kt_cg { };
+  cmu_indic_hin_ab_cg = self.callPackage ./cmu_indic_hin_ab_cg { };
+  cmu_indic_kan_plv_cg = self.callPackage ./cmu_indic_kan_plv_cg { };
+  cmu_indic_mar_aup_cg = self.callPackage ./cmu_indic_mar_aup_cg { };
+  cmu_indic_mar_slp_cg = self.callPackage ./cmu_indic_mar_slp_cg { };
+  cmu_indic_pan_amp_cg = self.callPackage ./cmu_indic_pan_amp_cg { };
+  cmu_indic_tam_sdr_cg = self.callPackage ./cmu_indic_tam_sdr_cg { };
+  cmu_indic_tel_kpn_cg = self.callPackage ./cmu_indic_tel_kpn_cg { };
+  cmu_indic_tel_sk_cg = self.callPackage ./cmu_indic_tel_sk_cg { };
+  cmu_indic_tel_ss_cg = self.callPackage ./cmu_indic_tel_ss_cg { };
+  cmu_us_aew_cg = self.callPackage ./cmu_us_aew_cg { };
+  cmu_us_ahw_cg = self.callPackage ./cmu_us_ahw_cg { };
+  cmu_us_aup_cg = self.callPackage ./cmu_us_aup_cg { };
+  cmu_us_awb_cg = self.callPackage ./cmu_us_awb_cg { };
+  cmu_us_axb_cg = self.callPackage ./cmu_us_axb_cg { };
+  cmu_us_bdl_cg = self.callPackage ./cmu_us_bdl_cg { };
+  cmu_us_clb_cg = self.callPackage ./cmu_us_clb_cg { };
+  cmu_us_eey_cg = self.callPackage ./cmu_us_eey_cg { };
+  cmu_us_fem_cg = self.callPackage ./cmu_us_fem_cg { };
+  cmu_us_gka_cg = self.callPackage ./cmu_us_gka_cg { };
+  cmu_us_jmk_cg = self.callPackage ./cmu_us_jmk_cg { };
+  cmu_us_ksp_cg = self.callPackage ./cmu_us_ksp_cg { };
+  cmu_us_ljm_cg = self.callPackage ./cmu_us_ljm_cg { };
+  cmu_us_lnh_cg = self.callPackage ./cmu_us_lnh_cg { };
+  cmu_us_rms_cg = self.callPackage ./cmu_us_rms_cg { };
+  cmu_us_rxr_cg = self.callPackage ./cmu_us_rxr_cg { };
+  cmu_us_slp_cg = self.callPackage ./cmu_us_slp_cg { };
+  cmu_us_slt_cg = self.callPackage ./cmu_us_slt_cg { };
+  kal_diphone = self.callPackage ./kal_diphone { };
+  rab_diphone = self.callPackage ./rab_diphone { };
+  # keep-sorted end
 })
diff --git a/pkgs/by-name/fe/festival/voices/kal_diphone/default.nix b/pkgs/by-name/fe/festival/voices/kal_diphone/default.nix
new file mode 100644
index 000000000000..6406c1e5ec19
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/kal_diphone/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-kal-diphone";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_kallpc16k.tar.gz";
+    hash = "sha256-gJxKte2eTfSmWLWNXFb+NQVXI/ANgaI4Fo9aHr2u0Iw=";
+  };
+
+  passthru.voiceName = "kal_diphone";
+
+  meta = with lib; {
+    description = "Festival English (US) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/rab_diphone/default.nix b/pkgs/by-name/fe/festival/voices/rab_diphone/default.nix
new file mode 100644
index 000000000000..48b0e6a15d83
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/rab_diphone/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "festvox-rab-diphone";
+  version = "2.5";
+
+  src = fetchurl {
+    url = "http://festvox.org/packed/festival/${finalAttrs.version}/voices/festvox_rablpc16k.tar.gz";
+    hash = "sha256-7NFLd8Uo6U37B25EBQEC/o+6V+X+gTrPeKZmKTF/UqU=";
+  };
+
+  passthru.voiceName = "rab_diphone";
+
+  meta = with lib; {
+    description = "Festival English (GB) voice ${finalAttrs.pname}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
