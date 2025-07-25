From: "Emilio Perez" <emiliopeju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: add support for the Soapy PlutoSDR driver
Date: Fri, 25 Jul 2025 14:16:08 +0000
Message-ID: <428352.patch.8043b0b82d27@nixpkgs.nixlore.dev>
In-Reply-To: <428352@nixpkgs.nixlore.dev>
References: <428352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428352/commits/8043b0b82d278b0c1e4c9f492e1c5bd26aa402ce
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index 7146c32d20fb..85c50fc52033 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -37,6 +37,7 @@
   soapyaudio,
   soapybladerf,
   soapyhackrf,
+  soapyplutosdr,
   soapyremote,
   soapyrtlsdr,
   soapyuhd,
@@ -46,6 +47,7 @@
     soapyaudio
     soapybladerf
     soapyhackrf
+    soapyplutosdr
     soapyremote
     soapyrtlsdr
     soapyuhd
