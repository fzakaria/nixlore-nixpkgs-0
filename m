From: "Eduardo Maia" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/prometheus: release note for speedtest-ookla-exporter
Date: Fri, 05 Dec 2025 03:03:25 +0000
Message-ID: <467982.patch.1e22e7b6d923@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982/commits/1e22e7b6d92343a0cfae37c46051bff44e835e7b
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 57de71d88285..8403d7db155f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
+- [speedtest-exporter](https://github.com/caarlos0/speedtest-exporter), exports Ookla speedtest results as a Prometheus exporter. Available as [services.prometheus.exporters.speedtest-ookla](#opt-services.prometheus.exporters.speedtest-ookla.enable).
+
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
 
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
