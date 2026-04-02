From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klipper-{firmware,flash}: update simulator configs
Date: Thu, 02 Apr 2026 15:45:39 +0000
Message-ID: <506045.patch.af1a75d97cfe@nixpkgs.nixlore.dev>
In-Reply-To: <506045@nixpkgs.nixlore.dev>
References: <506045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506045/commits/af1a75d97cfe1a7f8e582d6ef7ef65911f2d0025
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klipper-firmware/simulator.cfg | 3 +++
 pkgs/by-name/kl/klipper-flash/simulator.cfg    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/kl/klipper-firmware/simulator.cfg b/pkgs/by-name/kl/klipper-firmware/simulator.cfg
index adabf7f95afc..f6adc8a60c8d 100644
--- a/pkgs/by-name/kl/klipper-firmware/simulator.cfg
+++ b/pkgs/by-name/kl/klipper-firmware/simulator.cfg
@@ -30,11 +30,14 @@ CONFIG_WANT_ST7920=y
 CONFIG_WANT_HD44780=y
 CONFIG_WANT_ADXL345=y
 CONFIG_WANT_LIS2DW=y
+CONFIG_WANT_BMI160=y
 CONFIG_WANT_THERMOCOUPLE=y
 CONFIG_WANT_HX71X=y
 CONFIG_WANT_ADS1220=y
 CONFIG_WANT_SENSOR_ANGLE=y
 CONFIG_NEED_SENSOR_BULK=y
+CONFIG_WANT_TRIGGER_ANALOG=y
+CONFIG_NEED_SOS_FILTER=y
 CONFIG_CANBUS_FREQUENCY=1000000
 CONFIG_INLINE_STEPPER_HACK=y
 CONFIG_HAVE_GPIO=y
diff --git a/pkgs/by-name/kl/klipper-flash/simulator.cfg b/pkgs/by-name/kl/klipper-flash/simulator.cfg
index adabf7f95afc..f6adc8a60c8d 100644
--- a/pkgs/by-name/kl/klipper-flash/simulator.cfg
+++ b/pkgs/by-name/kl/klipper-flash/simulator.cfg
@@ -30,11 +30,14 @@ CONFIG_WANT_ST7920=y
 CONFIG_WANT_HD44780=y
 CONFIG_WANT_ADXL345=y
 CONFIG_WANT_LIS2DW=y
+CONFIG_WANT_BMI160=y
 CONFIG_WANT_THERMOCOUPLE=y
 CONFIG_WANT_HX71X=y
 CONFIG_WANT_ADS1220=y
 CONFIG_WANT_SENSOR_ANGLE=y
 CONFIG_NEED_SENSOR_BULK=y
+CONFIG_WANT_TRIGGER_ANALOG=y
+CONFIG_NEED_SOS_FILTER=y
 CONFIG_CANBUS_FREQUENCY=1000000
 CONFIG_INLINE_STEPPER_HACK=y
 CONFIG_HAVE_GPIO=y
