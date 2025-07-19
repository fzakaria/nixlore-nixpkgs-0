From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] treewide: remove `disabled = pythonOlder "3.10"`
Date: Sat, 19 Jul 2025 09:22:37 +0000
Message-ID: <426616.patch.24fbdd53496f@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/24fbdd53496f5952073db01190d9fb80756271dd
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-navigator/package.nix                   | 2 --
 pkgs/by-name/au/autosuspend/package.nix                         | 2 --
 pkgs/by-name/ca/canaille/package.nix                            | 2 --
 pkgs/by-name/ma/matrix-zulip-bridge/package.nix                 | 2 --
 pkgs/by-name/py/pyprland/package.nix                            | 2 --
 pkgs/by-name/re/retool/package.nix                              | 1 -
 pkgs/development/compilers/vyper/default.nix                    | 2 --
 pkgs/development/python-modules/aioaseko/default.nix            | 2 --
 pkgs/development/python-modules/aiocoap/default.nix             | 2 --
 pkgs/development/python-modules/aiocurrencylayer/default.nix    | 2 --
 pkgs/development/python-modules/aiohappyeyeballs/default.nix    | 2 --
 pkgs/development/python-modules/aiohomekit/default.nix          | 2 --
 pkgs/development/python-modules/aiomqtt/default.nix             | 2 --
 pkgs/development/python-modules/aiopinboard/default.nix         | 2 --
 pkgs/development/python-modules/aiopvpc/default.nix             | 2 --
 pkgs/development/python-modules/aioruckus/default.nix           | 2 --
 pkgs/development/python-modules/aiosteamist/default.nix         | 2 --
 pkgs/development/python-modules/aiowatttime/default.nix         | 2 --
 pkgs/development/python-modules/aiowmi/default.nix              | 2 --
 pkgs/development/python-modules/airtouch5py/default.nix         | 2 --
 pkgs/development/python-modules/alexapy/default.nix             | 2 --
 pkgs/development/python-modules/androidtvremote2/default.nix    | 2 --
 pkgs/development/python-modules/aniso8601/default.nix           | 2 --
 pkgs/development/python-modules/anova-wifi/default.nix          | 2 --
 pkgs/development/python-modules/asdf-astropy/default.nix        | 2 --
 .../python-modules/asdf-coordinates-schemas/default.nix         | 2 --
 pkgs/development/python-modules/asdf-wcs-schemas/default.nix    | 2 --
 pkgs/development/python-modules/automower-ble/default.nix       | 2 --
 pkgs/development/python-modules/avwx-engine/default.nix         | 2 --
 pkgs/development/python-modules/azure-kusto-data/default.nix    | 2 --
 pkgs/development/python-modules/azure-kusto-ingest/default.nix  | 2 --
 pkgs/development/python-modules/base58/default.nix              | 2 --
 pkgs/development/python-modules/bdffont/default.nix             | 2 --
 pkgs/development/python-modules/beanhub-cli/default.nix         | 2 --
 .../development/python-modules/bluetooth-data-tools/default.nix | 2 --
 pkgs/development/python-modules/boschshcpy/default.nix          | 2 --
 pkgs/development/python-modules/bucketstore/default.nix         | 2 --
 pkgs/development/python-modules/bugsnag/default.nix             | 2 --
 pkgs/development/python-modules/bx-py-utils/default.nix         | 2 --
 pkgs/development/python-modules/cartopy/default.nix             | 2 --
 pkgs/development/python-modules/celery-types/default.nix        | 2 --
 .../python-modules/character-encoding-utils/default.nix         | 2 --
 pkgs/development/python-modules/clip-anytorch/default.nix       | 2 --
 pkgs/development/python-modules/colcon-cargo/default.nix        | 2 --
 pkgs/development/python-modules/comicon/default.nix             | 1 -
 pkgs/development/python-modules/connect-box/default.nix         | 2 --
 pkgs/development/python-modules/convertertools/default.nix      | 2 --
 pkgs/development/python-modules/cpe/default.nix                 | 2 --
 pkgs/development/python-modules/craft-platforms/default.nix     | 2 --
 pkgs/development/python-modules/cssselect2/default.nix          | 2 --
 pkgs/development/python-modules/cymruwhois/default.nix          | 2 --
 pkgs/development/python-modules/datashaper/default.nix          | 2 --
 pkgs/development/python-modules/dbt-redshift/default.nix        | 2 --
 pkgs/development/python-modules/diofant/default.nix             | 2 --
 pkgs/development/python-modules/dissect-cim/default.nix         | 2 --
 pkgs/development/python-modules/dissect-etl/default.nix         | 2 --
 pkgs/development/python-modules/dissect-evidence/default.nix    | 2 --
 pkgs/development/python-modules/dissect-ffs/default.nix         | 2 --
 pkgs/development/python-modules/dissect-sql/default.nix         | 2 --
 pkgs/development/python-modules/dissect-vmfs/default.nix        | 2 --
 pkgs/development/python-modules/django-stubs-ext/default.nix    | 2 --
 pkgs/development/python-modules/django/5_1.nix                  | 2 --
 pkgs/development/python-modules/django/5_2.nix                  | 2 --
 pkgs/development/python-modules/doc8/default.nix                | 2 --
 pkgs/development/python-modules/dploot/default.nix              | 2 --
 pkgs/development/python-modules/drf-ujson2/default.nix          | 2 --
 pkgs/development/python-modules/duet/default.nix                | 2 --
 pkgs/development/python-modules/edk2-pytool-library/default.nix | 2 --
 pkgs/development/python-modules/etils/default.nix               | 2 --
 pkgs/development/python-modules/exitcode/default.nix            | 2 --
 pkgs/development/python-modules/facedancer/default.nix          | 1 -
 pkgs/development/python-modules/fairscale/default.nix           | 2 --
 pkgs/development/python-modules/flask-limiter/default.nix       | 2 --
 pkgs/development/python-modules/flatten-json/default.nix        | 2 --
 pkgs/development/python-modules/flux-led/default.nix            | 2 --
 pkgs/development/python-modules/fmpy/default.nix                | 1 -
 pkgs/development/python-modules/gamble/default.nix              | 2 --
 pkgs/development/python-modules/gardena-bluetooth/default.nix   | 2 --
 pkgs/development/python-modules/garminconnect/default.nix       | 2 --
 pkgs/development/python-modules/garth/default.nix               | 2 --
 pkgs/development/python-modules/gcal-sync/default.nix           | 2 --
 pkgs/development/python-modules/glymur/default.nix              | 2 --
 pkgs/development/python-modules/govee-local-api/default.nix     | 2 --
 pkgs/development/python-modules/greeneye-monitor/default.nix    | 2 --
 pkgs/development/python-modules/gwcs/default.nix                | 2 --
 .../development/python-modules/ha-mqtt-discoverable/default.nix | 2 --
 pkgs/development/python-modules/here-transit/default.nix        | 2 --
 pkgs/development/python-modules/highdicom/default.nix           | 2 --
 pkgs/development/python-modules/imgsize/default.nix             | 2 --
 .../python-modules/insteon-frontend-home-assistant/default.nix  | 2 --
 pkgs/development/python-modules/iopath/default.nix              | 2 --
 pkgs/development/python-modules/jh2/default.nix                 | 2 --
 pkgs/development/python-modules/json-api-doc/default.nix        | 2 --
 pkgs/development/python-modules/justnimbus/default.nix          | 2 --
 pkgs/development/python-modules/libpysal/default.nix            | 2 --
 pkgs/development/python-modules/librespot/default.nix           | 2 --
 pkgs/development/python-modules/limiter/default.nix             | 2 --
 pkgs/development/python-modules/linetable/default.nix           | 2 --
 pkgs/development/python-modules/loopy/default.nix               | 2 --
 pkgs/development/python-modules/matplotlib/default.nix          | 2 --
 pkgs/development/python-modules/mautrix/default.nix             | 2 --
 pkgs/development/python-modules/meraki/default.nix              | 2 --
 pkgs/development/python-modules/miauth/default.nix              | 2 --
 pkgs/development/python-modules/millheater/default.nix          | 2 --
 pkgs/development/python-modules/modbus-tk/default.nix           | 2 --
 pkgs/development/python-modules/molecule/default.nix            | 2 --
 pkgs/development/python-modules/monzopy/default.nix             | 2 --
 pkgs/development/python-modules/ms-active-directory/default.nix | 2 --
 pkgs/development/python-modules/myjwt/default.nix               | 2 --
 pkgs/development/python-modules/myst-docutils/default.nix       | 2 --
 pkgs/development/python-modules/myst-parser/default.nix         | 2 --
 pkgs/development/python-modules/nbxmpp/default.nix              | 2 --
 pkgs/development/python-modules/nexusformat/default.nix         | 2 --
 pkgs/development/python-modules/ninebot-ble/default.nix         | 2 --
 pkgs/development/python-modules/nitransforms/default.nix        | 2 --
 pkgs/development/python-modules/nocasedict/default.nix          | 2 --
 pkgs/development/python-modules/nocaselist/default.nix          | 2 --
 .../python-modules/notifications-android-tv/default.nix         | 1 -
 pkgs/development/python-modules/omemo-dr/default.nix            | 2 --
 pkgs/development/python-modules/opcua-widgets/default.nix       | 2 --
 .../python-modules/opsdroid-get-image-size/default.nix          | 2 --
 pkgs/development/python-modules/owslib/default.nix              | 2 --
 pkgs/development/python-modules/packaging-legacy/default.nix    | 2 --
 pkgs/development/python-modules/pandantic/default.nix           | 2 --
 pkgs/development/python-modules/pandas-stubs/default.nix        | 2 --
 pkgs/development/python-modules/pcffont/default.nix             | 2 --
 pkgs/development/python-modules/plumbum/default.nix             | 2 --
 pkgs/development/python-modules/plyara/default.nix              | 2 --
 pkgs/development/python-modules/powerapi/default.nix            | 2 --
 pkgs/development/python-modules/pure-protobuf/default.nix       | 1 -
 pkgs/development/python-modules/py-aosmith/default.nix          | 2 --
 pkgs/development/python-modules/py-dormakaba-dkey/default.nix   | 2 --
 pkgs/development/python-modules/pyairvisual/default.nix         | 2 --
 pkgs/development/python-modules/pydrawise/default.nix           | 2 --
 pkgs/development/python-modules/pyfireservicerota/default.nix   | 2 --
 pkgs/development/python-modules/pyflipper/default.nix           | 2 --
 pkgs/development/python-modules/pyflume/default.nix             | 2 --
 pkgs/development/python-modules/pygatt/default.nix              | 2 --
 pkgs/development/python-modules/pygraphviz/default.nix          | 2 --
 pkgs/development/python-modules/pyinfra/default.nix             | 2 --
 pkgs/development/python-modules/pylitejet/default.nix           | 2 --
 pkgs/development/python-modules/pylitterbot/default.nix         | 2 --
 pkgs/development/python-modules/pyngo/default.nix               | 2 --
 pkgs/development/python-modules/pyoutbreaksnearme/default.nix   | 2 --
 pkgs/development/python-modules/pypalazzetti/default.nix        | 2 --
 pkgs/development/python-modules/pyrainbird/default.nix          | 2 --
 pkgs/development/python-modules/pyrympro/default.nix            | 2 --
 pkgs/development/python-modules/pysqueezebox/default.nix        | 2 --
 pkgs/development/python-modules/pytenable/default.nix           | 2 --
 pkgs/development/python-modules/pytest-ansible/default.nix      | 2 --
 pkgs/development/python-modules/pytest-parallel/default.nix     | 2 --
 pkgs/development/python-modules/python-benedict/default.nix     | 2 --
 pkgs/development/python-modules/python-fsutil/default.nix       | 2 --
 pkgs/development/python-modules/python-heatclient/default.nix   | 2 --
 pkgs/development/python-modules/python-zaqarclient/default.nix  | 2 --
 pkgs/development/python-modules/pytile/default.nix              | 2 --
 pkgs/development/python-modules/pytouchlinesl/default.nix       | 2 --
 pkgs/development/python-modules/pytrydan/default.nix            | 2 --
 pkgs/development/python-modules/radish-bdd/default.nix          | 2 --
 pkgs/development/python-modules/ratarmountcore/default.nix      | 2 --
 pkgs/development/python-modules/refery/default.nix              | 2 --
 pkgs/development/python-modules/regenmaschine/default.nix       | 2 --
 pkgs/development/python-modules/rendercv-fonts/default.nix      | 2 --
 pkgs/development/python-modules/reproject/default.nix           | 2 --
 pkgs/development/python-modules/result/default.nix              | 2 --
 pkgs/development/python-modules/retry2/default.nix              | 2 --
 pkgs/development/python-modules/returns/default.nix             | 2 --
 pkgs/development/python-modules/reverse-geocode/default.nix     | 2 --
 pkgs/development/python-modules/rmrl/default.nix                | 2 --
 pkgs/development/python-modules/rmscene/default.nix             | 2 --
 pkgs/development/python-modules/roombapy/default.nix            | 2 --
 pkgs/development/python-modules/rtsp-to-webrtc/default.nix      | 2 --
 pkgs/development/python-modules/rzpipe/default.nix              | 2 --
 pkgs/development/python-modules/sanix/default.nix               | 2 --
 pkgs/development/python-modules/scim2-tester/default.nix        | 2 --
 pkgs/development/python-modules/screenlogicpy/default.nix       | 2 --
 pkgs/development/python-modules/secure/default.nix              | 2 --
 pkgs/development/python-modules/securetar/default.nix           | 2 --
 pkgs/development/python-modules/securityreporter/default.nix    | 2 --
 pkgs/development/python-modules/sensorpush-ble/default.nix      | 2 --
 pkgs/development/python-modules/simplisafe-python/default.nix   | 2 --
 pkgs/development/python-modules/snitun/default.nix              | 2 --
 pkgs/development/python-modules/socid-extractor/default.nix     | 2 --
 pkgs/development/python-modules/spatial-image/default.nix       | 2 --
 pkgs/development/python-modules/sqlalchemy-utils/default.nix    | 2 --
 pkgs/development/python-modules/stravalib/default.nix           | 2 --
 pkgs/development/python-modules/strawberry-graphql/default.nix  | 2 --
 pkgs/development/python-modules/stupidartnet/default.nix        | 2 --
 pkgs/development/python-modules/switchbot-api/default.nix       | 2 --
 pkgs/development/python-modules/tatsu/default.nix               | 2 --
 pkgs/development/python-modules/tesla-fleet-api/default.nix     | 2 --
 pkgs/development/python-modules/textualeffects/default.nix      | 2 --
 pkgs/development/python-modules/thinqconnect/default.nix        | 2 --
 pkgs/development/python-modules/time-machine/default.nix        | 2 --
 pkgs/development/python-modules/tinytuya/default.nix            | 2 --
 pkgs/development/python-modules/toml-adapt/default.nix          | 2 --
 .../development/python-modules/total-connect-client/default.nix | 2 --
 pkgs/development/python-modules/tree-sitter/default.nix         | 2 --
 pkgs/development/python-modules/truststore/default.nix          | 2 --
 pkgs/development/python-modules/turrishw/default.nix            | 2 --
 pkgs/development/python-modules/twscrape/default.nix            | 2 --
 pkgs/development/python-modules/typical/default.nix             | 2 --
 pkgs/development/python-modules/uiprotect/default.nix           | 2 --
 pkgs/development/python-modules/unidata-blocks/default.nix      | 2 --
 pkgs/development/python-modules/volkszaehler/default.nix        | 2 --
 pkgs/development/python-modules/volvooncall/default.nix         | 2 --
 pkgs/development/python-modules/withings-sync/default.nix       | 2 --
 pkgs/development/python-modules/xarray-einstats/default.nix     | 2 --
 pkgs/development/python-modules/xarray/default.nix              | 2 --
 pkgs/development/python-modules/xdg-base-dirs/default.nix       | 2 --
 pkgs/development/python-modules/xknx/default.nix                | 2 --
 pkgs/development/python-modules/yalexs-ble/default.nix          | 2 --
 pkgs/development/python-modules/zeversolar/default.nix          | 2 --
 pkgs/servers/mail/mailman/hyperkitty.nix                        | 2 --
 pkgs/tools/networking/maubot/default.nix                        | 1 -
 215 files changed, 423 deletions(-)

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
index 54bcee8124e3..6f341961cb07 100644
--- a/pkgs/by-name/an/ansible-navigator/package.nix
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication rec {
   version = "25.5.0";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.10";
-
   src = fetchPypi {
     inherit version;
     pname = "ansible_navigator";
diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index de1f824d1840..845af4111e3e 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -10,8 +10,6 @@ python3.pkgs.buildPythonApplication rec {
   version = "8.0.0";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "languitar";
     repo = "autosuspend";
diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index 9b1d6043b80b..1c0b229b8488 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -15,8 +15,6 @@ python.pkgs.buildPythonApplication rec {
   version = "0.0.74";
   pyproject = true;
 
-  disabled = python.pythonOlder "3.10";
-
   src = fetchFromGitLab {
     owner = "yaal";
     repo = "canaille";
diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
index 89d577665a1a..93b5ab3651e1 100644
--- a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
+++ b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
@@ -9,8 +9,6 @@ python3Packages.buildPythonApplication rec {
   version = "0.4.1";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "GearKite";
     repo = "MatrixZulipBridge";
diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
index 730da05985ee..d7a56b9716b9 100644
--- a/pkgs/by-name/py/pyprland/package.nix
+++ b/pkgs/by-name/py/pyprland/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication rec {
   version = "2.4.6";
   format = "pyproject";
 
-  disabled = python3Packages.pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "hyprland-community";
     repo = "pyprland";
diff --git a/pkgs/by-name/re/retool/package.nix b/pkgs/by-name/re/retool/package.nix
index f3e3fce7505d..c280eb05764e 100644
--- a/pkgs/by-name/re/retool/package.nix
+++ b/pkgs/by-name/re/retool/package.nix
@@ -11,7 +11,6 @@ python3.pkgs.buildPythonApplication rec {
   version = "2.3.9";
 
   pyproject = true;
-  disabled = python3.pkgs.pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "unexpectedpanda";
diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index 605f9af249cb..211a837161eb 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -33,8 +33,6 @@ buildPythonPackage rec {
   version = "0.4.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-IqdXNldAHYo7xpDWXWt3QWgABxgJeMOgX5iS2zHV3PU=";
diff --git a/pkgs/development/python-modules/aioaseko/default.nix b/pkgs/development/python-modules/aioaseko/default.nix
index f1f306deac3a..576309abd1e1 100644
--- a/pkgs/development/python-modules/aioaseko/default.nix
+++ b/pkgs/development/python-modules/aioaseko/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "milanmeu";
     repo = "aioaseko";
diff --git a/pkgs/development/python-modules/aiocoap/default.nix b/pkgs/development/python-modules/aiocoap/default.nix
index 2e7cec7569dc..b2dffa2ac4c5 100644
--- a/pkgs/development/python-modules/aiocoap/default.nix
+++ b/pkgs/development/python-modules/aiocoap/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "0.4.14";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "chrysn";
     repo = "aiocoap";
diff --git a/pkgs/development/python-modules/aiocurrencylayer/default.nix b/pkgs/development/python-modules/aiocurrencylayer/default.nix
index e1c86d9588b6..d4e2025d2570 100644
--- a/pkgs/development/python-modules/aiocurrencylayer/default.nix
+++ b/pkgs/development/python-modules/aiocurrencylayer/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.0.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "aiocurrencylayer";
diff --git a/pkgs/development/python-modules/aiohappyeyeballs/default.nix b/pkgs/development/python-modules/aiohappyeyeballs/default.nix
index f1c32db66e93..cc9ac5c91f63 100644
--- a/pkgs/development/python-modules/aiohappyeyeballs/default.nix
+++ b/pkgs/development/python-modules/aiohappyeyeballs/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "2.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "aiohappyeyeballs";
diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
index 4bd67403b3ad..f851bc6d46d2 100644
--- a/pkgs/development/python-modules/aiohomekit/default.nix
+++ b/pkgs/development/python-modules/aiohomekit/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "3.2.15";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Jc2k";
     repo = "aiohomekit";
diff --git a/pkgs/development/python-modules/aiomqtt/default.nix b/pkgs/development/python-modules/aiomqtt/default.nix
index 67afc6e13efe..c241cf36e667 100644
--- a/pkgs/development/python-modules/aiomqtt/default.nix
+++ b/pkgs/development/python-modules/aiomqtt/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "2.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "sbtinstruments";
     repo = "aiomqtt";
diff --git a/pkgs/development/python-modules/aiopinboard/default.nix b/pkgs/development/python-modules/aiopinboard/default.nix
index fe245a6ddd1a..100bfc91c3ea 100644
--- a/pkgs/development/python-modules/aiopinboard/default.nix
+++ b/pkgs/development/python-modules/aiopinboard/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2024.01.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "aiopinboard";
diff --git a/pkgs/development/python-modules/aiopvpc/default.nix b/pkgs/development/python-modules/aiopvpc/default.nix
index 0db3a0ba5c85..30e2e1f77642 100644
--- a/pkgs/development/python-modules/aiopvpc/default.nix
+++ b/pkgs/development/python-modules/aiopvpc/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "4.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "azogue";
     repo = "aiopvpc";
diff --git a/pkgs/development/python-modules/aioruckus/default.nix b/pkgs/development/python-modules/aioruckus/default.nix
index 86eb1b659cdc..fd47f17c9640 100644
--- a/pkgs/development/python-modules/aioruckus/default.nix
+++ b/pkgs/development/python-modules/aioruckus/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.42";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "ms264556";
     repo = "aioruckus";
diff --git a/pkgs/development/python-modules/aiosteamist/default.nix b/pkgs/development/python-modules/aiosteamist/default.nix
index dc4e98180c40..56362532f795 100644
--- a/pkgs/development/python-modules/aiosteamist/default.nix
+++ b/pkgs/development/python-modules/aiosteamist/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "aiosteamist";
diff --git a/pkgs/development/python-modules/aiowatttime/default.nix b/pkgs/development/python-modules/aiowatttime/default.nix
index ab55efb83960..e8d0e7004b3b 100644
--- a/pkgs/development/python-modules/aiowatttime/default.nix
+++ b/pkgs/development/python-modules/aiowatttime/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "2024.06.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "aiowatttime";
diff --git a/pkgs/development/python-modules/aiowmi/default.nix b/pkgs/development/python-modules/aiowmi/default.nix
index c3ba37bf6a96..ed072d2f9802 100644
--- a/pkgs/development/python-modules/aiowmi/default.nix
+++ b/pkgs/development/python-modules/aiowmi/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.2.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "cesbit";
     repo = "aiowmi";
diff --git a/pkgs/development/python-modules/airtouch5py/default.nix b/pkgs/development/python-modules/airtouch5py/default.nix
index 52b85fdefa0e..73b00867541b 100644
--- a/pkgs/development/python-modules/airtouch5py/default.nix
+++ b/pkgs/development/python-modules/airtouch5py/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "danzel";
     repo = "airtouch5py";
diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
index dfe18239ee88..7b8fe6fa5d94 100644
--- a/pkgs/development/python-modules/alexapy/default.nix
+++ b/pkgs/development/python-modules/alexapy/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "1.29.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitLab {
     owner = "keatontaylor";
     repo = "alexapy";
diff --git a/pkgs/development/python-modules/androidtvremote2/default.nix b/pkgs/development/python-modules/androidtvremote2/default.nix
index b18c94da4344..9e04e0334ffb 100644
--- a/pkgs/development/python-modules/androidtvremote2/default.nix
+++ b/pkgs/development/python-modules/androidtvremote2/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.2.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "androidtvremote2";
diff --git a/pkgs/development/python-modules/aniso8601/default.nix b/pkgs/development/python-modules/aniso8601/default.nix
index 9951c28663d2..349820a3cbe7 100644
--- a/pkgs/development/python-modules/aniso8601/default.nix
+++ b/pkgs/development/python-modules/aniso8601/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "10.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-JUiPhmPdFSiuH1T5SsHqUa4ltNUxU5uLxwf+0YTRaEU=";
diff --git a/pkgs/development/python-modules/anova-wifi/default.nix b/pkgs/development/python-modules/anova-wifi/default.nix
index 07f9bcf2dfe5..11f245197d5c 100644
--- a/pkgs/development/python-modules/anova-wifi/default.nix
+++ b/pkgs/development/python-modules/anova-wifi/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.17.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Lash-L";
     repo = "anova_wifi";
diff --git a/pkgs/development/python-modules/asdf-astropy/default.nix b/pkgs/development/python-modules/asdf-astropy/default.nix
index 630ff8e349d4..4c852779cafc 100644
--- a/pkgs/development/python-modules/asdf-astropy/default.nix
+++ b/pkgs/development/python-modules/asdf-astropy/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "0.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "asdf-astropy";
diff --git a/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix b/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
index 0a7505db1801..f195b363b905 100644
--- a/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
+++ b/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "asdf-format";
     repo = "asdf-coordinates-schemas";
diff --git a/pkgs/development/python-modules/asdf-wcs-schemas/default.nix b/pkgs/development/python-modules/asdf-wcs-schemas/default.nix
index 30e8f9b0b15b..f03c246e202b 100644
--- a/pkgs/development/python-modules/asdf-wcs-schemas/default.nix
+++ b/pkgs/development/python-modules/asdf-wcs-schemas/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "asdf-format";
     repo = "asdf-wcs-schemas";
diff --git a/pkgs/development/python-modules/automower-ble/default.nix b/pkgs/development/python-modules/automower-ble/default.nix
index 4c335e0f52dd..f78794c638c6 100644
--- a/pkgs/development/python-modules/automower-ble/default.nix
+++ b/pkgs/development/python-modules/automower-ble/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.2.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "alistair23";
     repo = "AutoMower-BLE";
diff --git a/pkgs/development/python-modules/avwx-engine/default.nix b/pkgs/development/python-modules/avwx-engine/default.nix
index f05c71a97493..79fdedb770f7 100644
--- a/pkgs/development/python-modules/avwx-engine/default.nix
+++ b/pkgs/development/python-modules/avwx-engine/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "1.9.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "avwx-rest";
     repo = "avwx-engine";
diff --git a/pkgs/development/python-modules/azure-kusto-data/default.nix b/pkgs/development/python-modules/azure-kusto-data/default.nix
index 9ef5b0b7d97c..7e646aa20cd1 100644
--- a/pkgs/development/python-modules/azure-kusto-data/default.nix
+++ b/pkgs/development/python-modules/azure-kusto-data/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "4.6.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-kusto-python";
diff --git a/pkgs/development/python-modules/azure-kusto-ingest/default.nix b/pkgs/development/python-modules/azure-kusto-ingest/default.nix
index b9aa9fac7f94..aa79b0bd8444 100644
--- a/pkgs/development/python-modules/azure-kusto-ingest/default.nix
+++ b/pkgs/development/python-modules/azure-kusto-ingest/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "4.6.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-kusto-python";
diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
index c3a615af3e08..82aa0b7fb052 100644
--- a/pkgs/development/python-modules/base58/default.nix
+++ b/pkgs/development/python-modules/base58/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-xdDLP1tugejjXaV1Q4jdzG0NFLbGoTLLk9ae1YCnJ4w=";
diff --git a/pkgs/development/python-modules/bdffont/default.nix b/pkgs/development/python-modules/bdffont/default.nix
index efd659a974e0..88b29d55c7bc 100644
--- a/pkgs/development/python-modules/bdffont/default.nix
+++ b/pkgs/development/python-modules/bdffont/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.0.32";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "bdffont";
     inherit version;
diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
index c9a1f7abe3c8..f6132e58272e 100644
--- a/pkgs/development/python-modules/beanhub-cli/default.nix
+++ b/pkgs/development/python-modules/beanhub-cli/default.nix
@@ -42,8 +42,6 @@ buildPythonPackage rec {
   version = "2.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "LaunchPlatform";
     repo = "beanhub-cli";
diff --git a/pkgs/development/python-modules/bluetooth-data-tools/default.nix b/pkgs/development/python-modules/bluetooth-data-tools/default.nix
index a59e9bd08520..c7a26eebdc14 100644
--- a/pkgs/development/python-modules/bluetooth-data-tools/default.nix
+++ b/pkgs/development/python-modules/bluetooth-data-tools/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "1.28.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bluetooth-data-tools";
diff --git a/pkgs/development/python-modules/boschshcpy/default.nix b/pkgs/development/python-modules/boschshcpy/default.nix
index 5334e90c3c4d..58901e0b2f83 100644
--- a/pkgs/development/python-modules/boschshcpy/default.nix
+++ b/pkgs/development/python-modules/boschshcpy/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.2.105";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "tschamm";
     repo = "boschshcpy";
diff --git a/pkgs/development/python-modules/bucketstore/default.nix b/pkgs/development/python-modules/bucketstore/default.nix
index 71b7e1ec545a..bfbc0d8799b9 100644
--- a/pkgs/development/python-modules/bucketstore/default.nix
+++ b/pkgs/development/python-modules/bucketstore/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jpetrucciani";
     repo = "bucketstore";
diff --git a/pkgs/development/python-modules/bugsnag/default.nix b/pkgs/development/python-modules/bugsnag/default.nix
index b9f416619acc..49f88e445021 100644
--- a/pkgs/development/python-modules/bugsnag/default.nix
+++ b/pkgs/development/python-modules/bugsnag/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "4.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bugsnag";
     repo = "bugsnag-python";
diff --git a/pkgs/development/python-modules/bx-py-utils/default.nix b/pkgs/development/python-modules/bx-py-utils/default.nix
index e4d881163576..79baadaef384 100644
--- a/pkgs/development/python-modules/bx-py-utils/default.nix
+++ b/pkgs/development/python-modules/bx-py-utils/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   pname = "bx-py-utils";
   version = "109";
 
-  disabled = pythonOlder "3.10";
-
   pyproject = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index fc842ff4fd4c..5a7c9f141b5f 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "0.24.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-AckQ1WNMaafv3sRuChfUc9Iyh2fwAdTcC1xLSOWFyL0=";
diff --git a/pkgs/development/python-modules/celery-types/default.nix b/pkgs/development/python-modules/celery-types/default.nix
index 660640123443..cb7204b2ce48 100644
--- a/pkgs/development/python-modules/celery-types/default.nix
+++ b/pkgs/development/python-modules/celery-types/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.23.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "celery_types";
     inherit version;
diff --git a/pkgs/development/python-modules/character-encoding-utils/default.nix b/pkgs/development/python-modules/character-encoding-utils/default.nix
index 663d89f5ab68..5c81ddda9a27 100644
--- a/pkgs/development/python-modules/character-encoding-utils/default.nix
+++ b/pkgs/development/python-modules/character-encoding-utils/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.0.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "character_encoding_utils";
     inherit version;
diff --git a/pkgs/development/python-modules/clip-anytorch/default.nix b/pkgs/development/python-modules/clip-anytorch/default.nix
index 53bd9b5008d3..402e84d29bf4 100644
--- a/pkgs/development/python-modules/clip-anytorch/default.nix
+++ b/pkgs/development/python-modules/clip-anytorch/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "2.6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "rom1504";
     repo = "CLIP";
diff --git a/pkgs/development/python-modules/colcon-cargo/default.nix b/pkgs/development/python-modules/colcon-cargo/default.nix
index 42f8a857e58d..d57cdb9207ea 100644
--- a/pkgs/development/python-modules/colcon-cargo/default.nix
+++ b/pkgs/development/python-modules/colcon-cargo/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.1.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-cargo";
diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
index 068452ae4ef5..c712337c5380 100644
--- a/pkgs/development/python-modules/comicon/default.nix
+++ b/pkgs/development/python-modules/comicon/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
   pname = "comicon";
   version = "1.5.0";
   pyproject = true;
-  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "potatoeggy";
diff --git a/pkgs/development/python-modules/connect-box/default.nix b/pkgs/development/python-modules/connect-box/default.nix
index f0a52e39b249..d3a4a9668217 100644
--- a/pkgs/development/python-modules/connect-box/default.nix
+++ b/pkgs/development/python-modules/connect-box/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "0.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-connect-box";
diff --git a/pkgs/development/python-modules/convertertools/default.nix b/pkgs/development/python-modules/convertertools/default.nix
index 2114a6955ed2..c8b7b3944834 100644
--- a/pkgs/development/python-modules/convertertools/default.nix
+++ b/pkgs/development/python-modules/convertertools/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bluetooth-devices";
     repo = "convertertools";
diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
index c393a6fcb5be..1fcf76d1b1bd 100644
--- a/pkgs/development/python-modules/cpe/default.nix
+++ b/pkgs/development/python-modules/cpe/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "nilp0inter";
     repo = "cpe";
diff --git a/pkgs/development/python-modules/craft-platforms/default.nix b/pkgs/development/python-modules/craft-platforms/default.nix
index f3d5a0a39168..18b952fe21f5 100644
--- a/pkgs/development/python-modules/craft-platforms/default.nix
+++ b/pkgs/development/python-modules/craft-platforms/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "craft-platforms";
diff --git a/pkgs/development/python-modules/cssselect2/default.nix b/pkgs/development/python-modules/cssselect2/default.nix
index c024d3a2d680..e80ff7e4b613 100644
--- a/pkgs/development/python-modules/cssselect2/default.nix
+++ b/pkgs/development/python-modules/cssselect2/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-dnT/uVSjtGFiOSruKjoK7bLhTs+Z/MKGRJAPTm4+nTo=";
diff --git a/pkgs/development/python-modules/cymruwhois/default.nix b/pkgs/development/python-modules/cymruwhois/default.nix
index 070dc04cb0d4..f3bee1b7efb3 100644
--- a/pkgs/development/python-modules/cymruwhois/default.nix
+++ b/pkgs/development/python-modules/cymruwhois/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "JustinAzoff";
     repo = "python-cymruwhois";
diff --git a/pkgs/development/python-modules/datashaper/default.nix b/pkgs/development/python-modules/datashaper/default.nix
index 3ad28d2228ed..20da5d3f2664 100644
--- a/pkgs/development/python-modules/datashaper/default.nix
+++ b/pkgs/development/python-modules/datashaper/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.0.49";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Bb+6WWRHSmK91SWew/oBc9AeNlIItqSv9OoOYwlqdTM=";
diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
index 91b9d9b30b1c..1875b5f40d93 100644
--- a/pkgs/development/python-modules/dbt-redshift/default.nix
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-redshift";
diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index 696e8e4e63ad..512db4000824 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "0.14.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "diofant";
     repo = "diofant";
diff --git a/pkgs/development/python-modules/dissect-cim/default.nix b/pkgs/development/python-modules/dissect-cim/default.nix
index 4a2cd54aaf45..0fc97c911900 100644
--- a/pkgs/development/python-modules/dissect-cim/default.nix
+++ b/pkgs/development/python-modules/dissect-cim/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.cim";
diff --git a/pkgs/development/python-modules/dissect-etl/default.nix b/pkgs/development/python-modules/dissect-etl/default.nix
index 3d04c3652f39..3180aabef603 100644
--- a/pkgs/development/python-modules/dissect-etl/default.nix
+++ b/pkgs/development/python-modules/dissect-etl/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "3.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.etl";
diff --git a/pkgs/development/python-modules/dissect-evidence/default.nix b/pkgs/development/python-modules/dissect-evidence/default.nix
index afb1cdc41319..07c982cb4816 100644
--- a/pkgs/development/python-modules/dissect-evidence/default.nix
+++ b/pkgs/development/python-modules/dissect-evidence/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.evidence";
diff --git a/pkgs/development/python-modules/dissect-ffs/default.nix b/pkgs/development/python-modules/dissect-ffs/default.nix
index 9f7a1b2b9349..021c47cb6408 100644
--- a/pkgs/development/python-modules/dissect-ffs/default.nix
+++ b/pkgs/development/python-modules/dissect-ffs/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.ffs";
diff --git a/pkgs/development/python-modules/dissect-sql/default.nix b/pkgs/development/python-modules/dissect-sql/default.nix
index ec328ece8891..724bbccf3c35 100644
--- a/pkgs/development/python-modules/dissect-sql/default.nix
+++ b/pkgs/development/python-modules/dissect-sql/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.sql";
diff --git a/pkgs/development/python-modules/dissect-vmfs/default.nix b/pkgs/development/python-modules/dissect-vmfs/default.nix
index 8f91f46dcecc..e33ca72fa618 100644
--- a/pkgs/development/python-modules/dissect-vmfs/default.nix
+++ b/pkgs/development/python-modules/dissect-vmfs/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.11";
   format = "pyproject";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.vmfs";
diff --git a/pkgs/development/python-modules/django-stubs-ext/default.nix b/pkgs/development/python-modules/django-stubs-ext/default.nix
index 40464d29fcff..8303d610dfc4 100644
--- a/pkgs/development/python-modules/django-stubs-ext/default.nix
+++ b/pkgs/development/python-modules/django-stubs-ext/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "5.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "django_stubs_ext";
     inherit version;
diff --git a/pkgs/development/python-modules/django/5_1.nix b/pkgs/development/python-modules/django/5_1.nix
index 4b2b815d9d11..155ce370ab0c 100644
--- a/pkgs/development/python-modules/django/5_1.nix
+++ b/pkgs/development/python-modules/django/5_1.nix
@@ -46,8 +46,6 @@ buildPythonPackage rec {
   version = "5.1.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "django";
     repo = "django";
diff --git a/pkgs/development/python-modules/django/5_2.nix b/pkgs/development/python-modules/django/5_2.nix
index 7d28672ec604..01c7efc828a7 100644
--- a/pkgs/development/python-modules/django/5_2.nix
+++ b/pkgs/development/python-modules/django/5_2.nix
@@ -46,8 +46,6 @@ buildPythonPackage rec {
   version = "5.2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "django";
     repo = "django";
diff --git a/pkgs/development/python-modules/doc8/default.nix b/pkgs/development/python-modules/doc8/default.nix
index 1f3b4a7ba61b..f95b8e465365 100644
--- a/pkgs/development/python-modules/doc8/default.nix
+++ b/pkgs/development/python-modules/doc8/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-EmetMnWJcfvPmRRCQXo5Nce8nlJVDnNiLg5WulXqHUA=";
diff --git a/pkgs/development/python-modules/dploot/default.nix b/pkgs/development/python-modules/dploot/default.nix
index ba9adb6d2393..a5be2c86c001 100644
--- a/pkgs/development/python-modules/dploot/default.nix
+++ b/pkgs/development/python-modules/dploot/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-WY6SEBmvsvLtn6+KE4upL2n39kuGO4aK3cyGFOd9xIo=";
diff --git a/pkgs/development/python-modules/drf-ujson2/default.nix b/pkgs/development/python-modules/drf-ujson2/default.nix
index 94be92161e00..5c332499d3af 100644
--- a/pkgs/development/python-modules/drf-ujson2/default.nix
+++ b/pkgs/development/python-modules/drf-ujson2/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "1.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Amertz08";
     repo = "drf_ujson2";
diff --git a/pkgs/development/python-modules/duet/default.nix b/pkgs/development/python-modules/duet/default.nix
index 739f84709af1..928573480c38 100644
--- a/pkgs/development/python-modules/duet/default.nix
+++ b/pkgs/development/python-modules/duet/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.2.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "google";
     repo = "duet";
diff --git a/pkgs/development/python-modules/edk2-pytool-library/default.nix b/pkgs/development/python-modules/edk2-pytool-library/default.nix
index 820008e94ea7..07f216123cbc 100644
--- a/pkgs/development/python-modules/edk2-pytool-library/default.nix
+++ b/pkgs/development/python-modules/edk2-pytool-library/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "0.23.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "tianocore";
     repo = "edk2-pytool-library";
diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
index 8d87ec860f53..a9392f3804f1 100644
--- a/pkgs/development/python-modules/etils/default.nix
+++ b/pkgs/development/python-modules/etils/default.nix
@@ -39,8 +39,6 @@ buildPythonPackage rec {
   version = "1.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-pbYMcflbzS1D1On7PcOHkSDB9gRyu1zhn3qGCx1E9gc=";
diff --git a/pkgs/development/python-modules/exitcode/default.nix b/pkgs/development/python-modules/exitcode/default.nix
index 7ce60deaa335..f7389d0aa666 100644
--- a/pkgs/development/python-modules/exitcode/default.nix
+++ b/pkgs/development/python-modules/exitcode/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "rumpelsepp";
     repo = "exitcode";
diff --git a/pkgs/development/python-modules/facedancer/default.nix b/pkgs/development/python-modules/facedancer/default.nix
index e341d09aff69..6d633403613d 100644
--- a/pkgs/development/python-modules/facedancer/default.nix
+++ b/pkgs/development/python-modules/facedancer/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
   pname = "facedancer";
   version = "3.1.0";
   pyproject = true;
-  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
diff --git a/pkgs/development/python-modules/fairscale/default.nix b/pkgs/development/python-modules/fairscale/default.nix
index 8c40ab74dda5..0ea38ec44c03 100644
--- a/pkgs/development/python-modules/fairscale/default.nix
+++ b/pkgs/development/python-modules/fairscale/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage {
   inherit pname version;
   format = "pyproject";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "facebookresearch";
     repo = "fairscale";
diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
index e86cddce2f5d..5346f4eaf49e 100644
--- a/pkgs/development/python-modules/flask-limiter/default.nix
+++ b/pkgs/development/python-modules/flask-limiter/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "3.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "alisaifee";
     repo = "flask-limiter";
diff --git a/pkgs/development/python-modules/flatten-json/default.nix b/pkgs/development/python-modules/flatten-json/default.nix
index 408eb95d572c..6974e783038e 100644
--- a/pkgs/development/python-modules/flatten-json/default.nix
+++ b/pkgs/development/python-modules/flatten-json/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.1.13";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "amirziai";
     repo = "flatten";
diff --git a/pkgs/development/python-modules/flux-led/default.nix b/pkgs/development/python-modules/flux-led/default.nix
index bd69a1f647ac..31ff5b079977 100644
--- a/pkgs/development/python-modules/flux-led/default.nix
+++ b/pkgs/development/python-modules/flux-led/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "flux_led";
diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
index 9401238f13c6..3d772559a2ec 100644
--- a/pkgs/development/python-modules/fmpy/default.nix
+++ b/pkgs/development/python-modules/fmpy/default.nix
@@ -39,7 +39,6 @@
 buildPythonPackage rec {
   pname = "fmpy";
   version = "0.3.23";
-  disabled = pythonOlder "3.10";
   pyproject = true;
 
   # Bumping version? Make sure to look through the commit history for
diff --git a/pkgs/development/python-modules/gamble/default.nix b/pkgs/development/python-modules/gamble/default.nix
index e063be70c3f0..12e54516fe4f 100644
--- a/pkgs/development/python-modules/gamble/default.nix
+++ b/pkgs/development/python-modules/gamble/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.14.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jpetrucciani";
     repo = "gamble";
diff --git a/pkgs/development/python-modules/gardena-bluetooth/default.nix b/pkgs/development/python-modules/gardena-bluetooth/default.nix
index c2265d3cf9dc..ac3bd646cdc9 100644
--- a/pkgs/development/python-modules/gardena-bluetooth/default.nix
+++ b/pkgs/development/python-modules/gardena-bluetooth/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "gardena-bluetooth";
diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index 23b99708a471..fe581b088fff 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.2.28";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-garminconnect";
diff --git a/pkgs/development/python-modules/garth/default.nix b/pkgs/development/python-modules/garth/default.nix
index 676557ce318a..87214e67f508 100644
--- a/pkgs/development/python-modules/garth/default.nix
+++ b/pkgs/development/python-modules/garth/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.5.17";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-SO3pOMOLL9cHd+VccCVTh3XZPBBH9DzHxEgfKgSxCcs=";
diff --git a/pkgs/development/python-modules/gcal-sync/default.nix b/pkgs/development/python-modules/gcal-sync/default.nix
index ef8337336a79..e014adf738e6 100644
--- a/pkgs/development/python-modules/gcal-sync/default.nix
+++ b/pkgs/development/python-modules/gcal-sync/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "7.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "gcal_sync";
diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
index ebc6d0134203..354c769db191 100644
--- a/pkgs/development/python-modules/glymur/default.nix
+++ b/pkgs/development/python-modules/glymur/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.13.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "quintusdias";
     repo = "glymur";
diff --git a/pkgs/development/python-modules/govee-local-api/default.nix b/pkgs/development/python-modules/govee-local-api/default.nix
index 59fc90f1b53f..b51ba342faab 100644
--- a/pkgs/development/python-modules/govee-local-api/default.nix
+++ b/pkgs/development/python-modules/govee-local-api/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Galorhallen";
     repo = "govee-local-api";
diff --git a/pkgs/development/python-modules/greeneye-monitor/default.nix b/pkgs/development/python-modules/greeneye-monitor/default.nix
index 4c50379952c1..cb051f89760d 100644
--- a/pkgs/development/python-modules/greeneye-monitor/default.nix
+++ b/pkgs/development/python-modules/greeneye-monitor/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "5.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jkeljo";
     repo = "greeneye-monitor";
diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index 58359d328efb..bfcc18d14627 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "0.25.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "spacetelescope";
     repo = "gwcs";
diff --git a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
index 8eabbccc815c..b22c11a5a504 100644
--- a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
+++ b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.20.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "unixorn";
     repo = "ha-mqtt-discoverable";
diff --git a/pkgs/development/python-modules/here-transit/default.nix b/pkgs/development/python-modules/here-transit/default.nix
index 2aae9b51fe53..22f078ca3ff2 100644
--- a/pkgs/development/python-modules/here-transit/default.nix
+++ b/pkgs/development/python-modules/here-transit/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   pname = "here-transit";
   version = "1.2.1";
 
-  disabled = pythonOlder "3.10";
-
   pyproject = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index 68eb98368a77..2cbe0c2ca0d7 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
   version = "0.25.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "MGHComputationalPathology";
     repo = "highdicom";
diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
index 0f7bb46a3b66..f5fd4295d89f 100644
--- a/pkgs/development/python-modules/imgsize/default.nix
+++ b/pkgs/development/python-modules/imgsize/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "3.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "ojii";
     repo = "imgsize";
diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
index 946e807c44c4..eca5adb8010f 100644
--- a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
+++ b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-NZwnx8tlXnsVCk4nvNjOg3cjSr2CnjqWcZG7xFTC2wA=";
diff --git a/pkgs/development/python-modules/iopath/default.nix b/pkgs/development/python-modules/iopath/default.nix
index 2f18e9de0744..0e41f76721e7 100644
--- a/pkgs/development/python-modules/iopath/default.nix
+++ b/pkgs/development/python-modules/iopath/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage {
   inherit pname version;
   format = "setuptools";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "facebookresearch";
     repo = "iopath";
diff --git a/pkgs/development/python-modules/jh2/default.nix b/pkgs/development/python-modules/jh2/default.nix
index 613fed741dd5..c6a118d08792 100644
--- a/pkgs/development/python-modules/jh2/default.nix
+++ b/pkgs/development/python-modules/jh2/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "5.0.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "h2";
diff --git a/pkgs/development/python-modules/json-api-doc/default.nix b/pkgs/development/python-modules/json-api-doc/default.nix
index ba8b757ed7bd..fc3ed3fee442 100644
--- a/pkgs/development/python-modules/json-api-doc/default.nix
+++ b/pkgs/development/python-modules/json-api-doc/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.15.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "julien-duponchelle";
     repo = "json-api-doc";
diff --git a/pkgs/development/python-modules/justnimbus/default.nix b/pkgs/development/python-modules/justnimbus/default.nix
index 5a05cc259ee1..37d33d3fcf43 100644
--- a/pkgs/development/python-modules/justnimbus/default.nix
+++ b/pkgs/development/python-modules/justnimbus/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.7.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "kvanzuijlen";
     repo = "justnimbus";
diff --git a/pkgs/development/python-modules/libpysal/default.nix b/pkgs/development/python-modules/libpysal/default.nix
index 99bd83935d17..e5c7503ef082 100644
--- a/pkgs/development/python-modules/libpysal/default.nix
+++ b/pkgs/development/python-modules/libpysal/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "4.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pysal";
     repo = "libpysal";
diff --git a/pkgs/development/python-modules/librespot/default.nix b/pkgs/development/python-modules/librespot/default.nix
index 4e08a9a5e1e3..9163b251943c 100644
--- a/pkgs/development/python-modules/librespot/default.nix
+++ b/pkgs/development/python-modules/librespot/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "0.0.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "kokarare1212";
     repo = "librespot-python";
diff --git a/pkgs/development/python-modules/limiter/default.nix b/pkgs/development/python-modules/limiter/default.nix
index ab7dc2851c51..2f22f8a86697 100644
--- a/pkgs/development/python-modules/limiter/default.nix
+++ b/pkgs/development/python-modules/limiter/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.3.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "alexdelorenzo";
     repo = "limiter";
diff --git a/pkgs/development/python-modules/linetable/default.nix b/pkgs/development/python-modules/linetable/default.nix
index 515535872fcf..1885f3f8653d 100644
--- a/pkgs/development/python-modules/linetable/default.nix
+++ b/pkgs/development/python-modules/linetable/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.0.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "amol-";
     repo = "linetable";
diff --git a/pkgs/development/python-modules/loopy/default.nix b/pkgs/development/python-modules/loopy/default.nix
index 0be0d9802eb9..81817fea19a7 100644
--- a/pkgs/development/python-modules/loopy/default.nix
+++ b/pkgs/development/python-modules/loopy/default.nix
@@ -33,8 +33,6 @@ buildPythonPackage rec {
   version = "2025.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "loopy";
diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 7f151fe2d364..a7d9a1a59b1d 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -84,8 +84,6 @@ buildPythonPackage rec {
   pname = "matplotlib";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-L4LSxbt66TqqpM1CrKZdds5jdvgzBPo6YwtWmsonTfA=";
diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 4f1e65cd8465..559d6c1fef2e 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
   version = "0.20.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "python";
diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index 5d0149d7c7ce..a4e846bce587 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "2.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "meraki";
     repo = "dashboard-api-python";
diff --git a/pkgs/development/python-modules/miauth/default.nix b/pkgs/development/python-modules/miauth/default.nix
index aec9084ed773..96faf9b7ecb3 100644
--- a/pkgs/development/python-modules/miauth/default.nix
+++ b/pkgs/development/python-modules/miauth/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "0.9.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-2/4nFInpdY8fb/b+sXhgT6ZPtEgBV+KHMyLnxIp6y/U=";
diff --git a/pkgs/development/python-modules/millheater/default.nix b/pkgs/development/python-modules/millheater/default.nix
index 0a36ae615300..52f0bee6147b 100644
--- a/pkgs/development/python-modules/millheater/default.nix
+++ b/pkgs/development/python-modules/millheater/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "012.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pymill";
diff --git a/pkgs/development/python-modules/modbus-tk/default.nix b/pkgs/development/python-modules/modbus-tk/default.nix
index b02aa6a0c9c0..67043e3fe98e 100644
--- a/pkgs/development/python-modules/modbus-tk/default.nix
+++ b/pkgs/development/python-modules/modbus-tk/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.1.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "modbus_tk";
     inherit version;
diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index bb6b16307f91..50543943559f 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "25.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-oljMrwotFaoLSS/Epa1jhouyKeCYRRzZpY+/QBW7pRA=";
diff --git a/pkgs/development/python-modules/monzopy/default.nix b/pkgs/development/python-modules/monzopy/default.nix
index 610803f9befa..a8f4b0b315e8 100644
--- a/pkgs/development/python-modules/monzopy/default.nix
+++ b/pkgs/development/python-modules/monzopy/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "JakeMartin-ICL";
     repo = "monzopy";
diff --git a/pkgs/development/python-modules/ms-active-directory/default.nix b/pkgs/development/python-modules/ms-active-directory/default.nix
index 4509eb0a4e0e..26cc3a1f7a6d 100644
--- a/pkgs/development/python-modules/ms-active-directory/default.nix
+++ b/pkgs/development/python-modules/ms-active-directory/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.14.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "zorn96";
     repo = "ms_active_directory";
diff --git a/pkgs/development/python-modules/myjwt/default.nix b/pkgs/development/python-modules/myjwt/default.nix
index 1b791667b90e..a734676265c6 100644
--- a/pkgs/development/python-modules/myjwt/default.nix
+++ b/pkgs/development/python-modules/myjwt/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "2.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "mBouamama";
     repo = "MyJWT";
diff --git a/pkgs/development/python-modules/myst-docutils/default.nix b/pkgs/development/python-modules/myst-docutils/default.nix
index 6bddcc128c96..d7506d9c384a 100644
--- a/pkgs/development/python-modules/myst-docutils/default.nix
+++ b/pkgs/development/python-modules/myst-docutils/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "4.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "MyST-Parser";
diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
index 447ceff2c2da..b573460a3481 100644
--- a/pkgs/development/python-modules/myst-parser/default.nix
+++ b/pkgs/development/python-modules/myst-parser/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "4.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "myst-parser";
diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index 4ca61a205a29..92434412fe58 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "6.2.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitLab {
     domain = "dev.gajim.org";
     owner = "gajim";
diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index e0bdb75a6365..64d9820bd435 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.0.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-zsIOnWgMbUaJl3tHnpQiF3+Qy48dwKDAvFlg6z8hW/M=";
diff --git a/pkgs/development/python-modules/ninebot-ble/default.nix b/pkgs/development/python-modules/ninebot-ble/default.nix
index 905acd753c85..961d1333e821 100644
--- a/pkgs/development/python-modules/ninebot-ble/default.nix
+++ b/pkgs/development/python-modules/ninebot-ble/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.0.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "ownbee";
     repo = "ninebot-ble";
diff --git a/pkgs/development/python-modules/nitransforms/default.nix b/pkgs/development/python-modules/nitransforms/default.nix
index 4a43c19b92eb..ee09d242978c 100644
--- a/pkgs/development/python-modules/nitransforms/default.nix
+++ b/pkgs/development/python-modules/nitransforms/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "25.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-bGyrFyB8pjE3zLymQTWXdPAUxDopFQdJ00aQszlOp5g=";
diff --git a/pkgs/development/python-modules/nocasedict/default.nix b/pkgs/development/python-modules/nocasedict/default.nix
index f50c1df9902f..04322844e5e6 100644
--- a/pkgs/development/python-modules/nocasedict/default.nix
+++ b/pkgs/development/python-modules/nocasedict/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.0.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-TKk09l31exDQ/KtfDDnp3MuTV3/58ivvmCZd2/EvivE=";
diff --git a/pkgs/development/python-modules/nocaselist/default.nix b/pkgs/development/python-modules/nocaselist/default.nix
index ddb10ecf6fdc..79f6880cd32f 100644
--- a/pkgs/development/python-modules/nocaselist/default.nix
+++ b/pkgs/development/python-modules/nocaselist/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-VXFNqEM/tIQ855dASXfkOF1ePfnkqgD33emD/YdBD+8=";
diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
index ee52b7e54eab..fe91f912952d 100644
--- a/pkgs/development/python-modules/notifications-android-tv/default.nix
+++ b/pkgs/development/python-modules/notifications-android-tv/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
   pname = "notifications-android-tv";
   version = "1.2.2";
   format = "pyproject";
-  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "engrbm87";
diff --git a/pkgs/development/python-modules/omemo-dr/default.nix b/pkgs/development/python-modules/omemo-dr/default.nix
index 83e221c729c6..6b17f5fd472d 100644
--- a/pkgs/development/python-modules/omemo-dr/default.nix
+++ b/pkgs/development/python-modules/omemo-dr/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-KoqMdyMdc5Sb3TdSeNTVomElK9ruUstiQayyUcIC02E=";
diff --git a/pkgs/development/python-modules/opcua-widgets/default.nix b/pkgs/development/python-modules/opcua-widgets/default.nix
index f12d7140ea62..fb506d1162ca 100644
--- a/pkgs/development/python-modules/opcua-widgets/default.nix
+++ b/pkgs/development/python-modules/opcua-widgets/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
     hash = "sha256-ABJlKYN5H/1k8ynvSTSoJBX12vTTyavuNUAmTJ84mn0=";
   };
 
-  disabled = pythonOlder "3.10";
-
   propagatedBuildInputs = [
     pyqt5
     asyncua
diff --git a/pkgs/development/python-modules/opsdroid-get-image-size/default.nix b/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
index e20545e9e51b..5e2470cf8be1 100644
--- a/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
+++ b/pkgs/development/python-modules/opsdroid-get-image-size/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.2.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "opsdroid_get_image_size";
     inherit version;
diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index 6e8fd74abaab..dcea67f89291 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "0.34.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "geopython";
     repo = "OWSLib";
diff --git a/pkgs/development/python-modules/packaging-legacy/default.nix b/pkgs/development/python-modules/packaging-legacy/default.nix
index 216ca3eb630d..7a30938a4e98 100644
--- a/pkgs/development/python-modules/packaging-legacy/default.nix
+++ b/pkgs/development/python-modules/packaging-legacy/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "23.0.post0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "di";
     repo = "packaging_legacy";
diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
index a8ba96fe5914..97f6c84480ee 100644
--- a/pkgs/development/python-modules/pandantic/default.nix
+++ b/pkgs/development/python-modules/pandantic/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "wesselhuising";
     repo = "pandantic";
diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index cc22e73d99d6..b3e833647554 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -39,8 +39,6 @@ buildPythonPackage rec {
   version = "2.2.3.250308";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pandas-dev";
     repo = "pandas-stubs";
diff --git a/pkgs/development/python-modules/pcffont/default.nix b/pkgs/development/python-modules/pcffont/default.nix
index 952e466262dd..58fb660573dd 100644
--- a/pkgs/development/python-modules/pcffont/default.nix
+++ b/pkgs/development/python-modules/pcffont/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.0.20";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "pcffont";
     inherit version;
diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index fdd6b39f655c..df7167380064 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "tomerfiliba";
     repo = "plumbum";
diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
index c6b3616286b0..873e4353c015 100644
--- a/pkgs/development/python-modules/plyara/default.nix
+++ b/pkgs/development/python-modules/plyara/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "2.2.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.10"; # https://github.com/plyara/plyara: "Plyara requires Python 3.10+"
-
   src = fetchFromGitHub {
     owner = "plyara";
     repo = "plyara";
diff --git a/pkgs/development/python-modules/powerapi/default.nix b/pkgs/development/python-modules/powerapi/default.nix
index b7b8b5835ea7..a01221e295f1 100644
--- a/pkgs/development/python-modules/powerapi/default.nix
+++ b/pkgs/development/python-modules/powerapi/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "2.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "powerapi-ng";
     repo = "powerapi";
diff --git a/pkgs/development/python-modules/pure-protobuf/default.nix b/pkgs/development/python-modules/pure-protobuf/default.nix
index 426be0ecab46..44b49cc68b3f 100644
--- a/pkgs/development/python-modules/pure-protobuf/default.nix
+++ b/pkgs/development/python-modules/pure-protobuf/default.nix
@@ -18,7 +18,6 @@ buildPythonPackage rec {
 
   format = "pyproject";
   # < 3.10 requires get-annotations which isn't packaged yet
-  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "eigenein";
diff --git a/pkgs/development/python-modules/py-aosmith/default.nix b/pkgs/development/python-modules/py-aosmith/default.nix
index fa36ca8d681b..2a51851ccb5c 100644
--- a/pkgs/development/python-modules/py-aosmith/default.nix
+++ b/pkgs/development/python-modules/py-aosmith/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.0.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bdr99";
     repo = "py-aosmith";
diff --git a/pkgs/development/python-modules/py-dormakaba-dkey/default.nix b/pkgs/development/python-modules/py-dormakaba-dkey/default.nix
index 1c0c4273c43a..cc7b5c41de38 100644
--- a/pkgs/development/python-modules/py-dormakaba-dkey/default.nix
+++ b/pkgs/development/python-modules/py-dormakaba-dkey/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.0.6";
   format = "pyproject";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "emontnemery";
     repo = "py-dormakaba-dkey";
diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
index cb8b3ada0d64..73c174570458 100644
--- a/pkgs/development/python-modules/pyairvisual/default.nix
+++ b/pkgs/development/python-modules/pyairvisual/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "2023.12.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "pyairvisual";
diff --git a/pkgs/development/python-modules/pydrawise/default.nix b/pkgs/development/python-modules/pydrawise/default.nix
index f8efe8e16b69..9e52623ebd09 100644
--- a/pkgs/development/python-modules/pydrawise/default.nix
+++ b/pkgs/development/python-modules/pydrawise/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "2025.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "dknowles2";
     repo = "pydrawise";
diff --git a/pkgs/development/python-modules/pyfireservicerota/default.nix b/pkgs/development/python-modules/pyfireservicerota/default.nix
index 2fb94c1b28df..09dc8c0c5cd4 100644
--- a/pkgs/development/python-modules/pyfireservicerota/default.nix
+++ b/pkgs/development/python-modules/pyfireservicerota/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.0.46";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-fireservicerota";
diff --git a/pkgs/development/python-modules/pyflipper/default.nix b/pkgs/development/python-modules/pyflipper/default.nix
index 1e4eabb239d9..21abfad96284 100644
--- a/pkgs/development/python-modules/pyflipper/default.nix
+++ b/pkgs/development/python-modules/pyflipper/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage {
   version = "0.18-unstable-2024-04-15";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "wh00hw";
     repo = "pyFlipper";
diff --git a/pkgs/development/python-modules/pyflume/default.nix b/pkgs/development/python-modules/pyflume/default.nix
index e3c1bfe56882..1f097cadc238 100644
--- a/pkgs/development/python-modules/pyflume/default.nix
+++ b/pkgs/development/python-modules/pyflume/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.8.7";
   format = "setuptools";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "ChrisMandich";
     repo = "PyFlume";
diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
index 6e6ff7905a00..010e32f06483 100644
--- a/pkgs/development/python-modules/pygatt/default.nix
+++ b/pkgs/development/python-modules/pygatt/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "5.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "peplin";
     repo = "pygatt";
diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
index f0a218a7883c..8fbe8f8b761a 100644
--- a/pkgs/development/python-modules/pygraphviz/default.nix
+++ b/pkgs/development/python-modules/pygraphviz/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.14";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pygraphviz";
     repo = "pygraphviz";
diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index 88bd5a77e525..80d5ef1e8e1f 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "3.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Fizzadar";
     repo = "pyinfra";
diff --git a/pkgs/development/python-modules/pylitejet/default.nix b/pkgs/development/python-modules/pylitejet/default.nix
index 6f8dec74b0ec..b23a5b9f3e52 100644
--- a/pkgs/development/python-modules/pylitejet/default.nix
+++ b/pkgs/development/python-modules/pylitejet/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.6.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "joncar";
     repo = "pylitejet";
diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index 696b3e20142a..dbf4081093d3 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "2024.2.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "natekspencer";
     repo = "pylitterbot";
diff --git a/pkgs/development/python-modules/pyngo/default.nix b/pkgs/development/python-modules/pyngo/default.nix
index df98a27e4ed7..5d05e23673dd 100644
--- a/pkgs/development/python-modules/pyngo/default.nix
+++ b/pkgs/development/python-modules/pyngo/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "2.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "yezz123";
     repo = "pyngo";
diff --git a/pkgs/development/python-modules/pyoutbreaksnearme/default.nix b/pkgs/development/python-modules/pyoutbreaksnearme/default.nix
index 62168cc25313..86f77c140a05 100644
--- a/pkgs/development/python-modules/pyoutbreaksnearme/default.nix
+++ b/pkgs/development/python-modules/pyoutbreaksnearme/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2023.12.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "pyoutbreaksnearme";
diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index afe57f70bb4e..2336646e0e6a 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.1.19";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "dotvav";
     repo = "py-palazzetti-api";
diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index ba3bd8c2eee9..7b0429163571 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
   version = "6.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "pyrainbird";
diff --git a/pkgs/development/python-modules/pyrympro/default.nix b/pkgs/development/python-modules/pyrympro/default.nix
index ad276f76dd3c..d2e9924b05b6 100644
--- a/pkgs/development/python-modules/pyrympro/default.nix
+++ b/pkgs/development/python-modules/pyrympro/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.0.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "OnFreund";
     repo = "pyrympro";
diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
index 6a0828f0a6b3..1a5dbcbf0ad3 100644
--- a/pkgs/development/python-modules/pysqueezebox/default.nix
+++ b/pkgs/development/python-modules/pysqueezebox/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.12.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "rajlaud";
     repo = "pysqueezebox";
diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index eb612b1e312d..1fe2d66d7c81 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -31,8 +31,6 @@ buildPythonPackage rec {
   version = "1.8.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "tenable";
     repo = "pyTenable";
diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
index 226f7d8c0b6c..345a417f878e 100644
--- a/pkgs/development/python-modules/pytest-ansible/default.nix
+++ b/pkgs/development/python-modules/pytest-ansible/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "25.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "ansible";
     repo = "pytest-ansible";
diff --git a/pkgs/development/python-modules/pytest-parallel/default.nix b/pkgs/development/python-modules/pytest-parallel/default.nix
index bb37a365c5cc..c8cb2323e6ea 100644
--- a/pkgs/development/python-modules/pytest-parallel/default.nix
+++ b/pkgs/development/python-modules/pytest-parallel/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage {
   inherit pname version;
   format = "setuptools";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "kevlened";
     repo = "pytest-parallel";
diff --git a/pkgs/development/python-modules/python-benedict/default.nix b/pkgs/development/python-modules/python-benedict/default.nix
index 8c0a132fe539..98f489412ef7 100644
--- a/pkgs/development/python-modules/python-benedict/default.nix
+++ b/pkgs/development/python-modules/python-benedict/default.nix
@@ -28,8 +28,6 @@ buildPythonPackage rec {
   version = "0.34.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "python-benedict";
diff --git a/pkgs/development/python-modules/python-fsutil/default.nix b/pkgs/development/python-modules/python-fsutil/default.nix
index f88377959251..448dddecdb37 100644
--- a/pkgs/development/python-modules/python-fsutil/default.nix
+++ b/pkgs/development/python-modules/python-fsutil/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.15.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "python-fsutil";
diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
index 73fce442a20c..dba48427e911 100644
--- a/pkgs/development/python-modules/python-heatclient/default.nix
+++ b/pkgs/development/python-modules/python-heatclient/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
   version = "4.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "python_heatclient";
     inherit version;
diff --git a/pkgs/development/python-modules/python-zaqarclient/default.nix b/pkgs/development/python-modules/python-zaqarclient/default.nix
index a56b71cd1979..23b680a19a5a 100644
--- a/pkgs/development/python-modules/python-zaqarclient/default.nix
+++ b/pkgs/development/python-modules/python-zaqarclient/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "4.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-zaqarclient";
diff --git a/pkgs/development/python-modules/pytile/default.nix b/pkgs/development/python-modules/pytile/default.nix
index 3b7548b5ff78..aa0af1cc1709 100644
--- a/pkgs/development/python-modules/pytile/default.nix
+++ b/pkgs/development/python-modules/pytile/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "2024.12.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "pytile";
diff --git a/pkgs/development/python-modules/pytouchlinesl/default.nix b/pkgs/development/python-modules/pytouchlinesl/default.nix
index 63d1611a926c..9242e2067ebb 100644
--- a/pkgs/development/python-modules/pytouchlinesl/default.nix
+++ b/pkgs/development/python-modules/pytouchlinesl/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jnsgruk";
     repo = "pytouchlinesl";
diff --git a/pkgs/development/python-modules/pytrydan/default.nix b/pkgs/development/python-modules/pytrydan/default.nix
index c788b46487b7..fbfd292a0317 100644
--- a/pkgs/development/python-modules/pytrydan/default.nix
+++ b/pkgs/development/python-modules/pytrydan/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.8.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "dgomes";
     repo = "pytrydan";
diff --git a/pkgs/development/python-modules/radish-bdd/default.nix b/pkgs/development/python-modules/radish-bdd/default.nix
index 8abe78c1ac54..f79cd48a1bb3 100644
--- a/pkgs/development/python-modules/radish-bdd/default.nix
+++ b/pkgs/development/python-modules/radish-bdd/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.18.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = pname;
     repo = "radish";
diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
index 3d5ef3529f57..a49302509145 100644
--- a/pkgs/development/python-modules/ratarmountcore/default.nix
+++ b/pkgs/development/python-modules/ratarmountcore/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "mxmlnkn";
     repo = "ratarmount";
diff --git a/pkgs/development/python-modules/refery/default.nix b/pkgs/development/python-modules/refery/default.nix
index cddfa64d361f..01daedc0ce4f 100644
--- a/pkgs/development/python-modules/refery/default.nix
+++ b/pkgs/development/python-modules/refery/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "refery" ];
 
-  disabled = pythonOlder "3.10";
-
   # No tests yet
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/regenmaschine/default.nix b/pkgs/development/python-modules/regenmaschine/default.nix
index 8a15cd56eba3..741754988b43 100644
--- a/pkgs/development/python-modules/regenmaschine/default.nix
+++ b/pkgs/development/python-modules/regenmaschine/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2024.03.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "regenmaschine";
diff --git a/pkgs/development/python-modules/rendercv-fonts/default.nix b/pkgs/development/python-modules/rendercv-fonts/default.nix
index 570aeb766933..e6749b2edfe4 100644
--- a/pkgs/development/python-modules/rendercv-fonts/default.nix
+++ b/pkgs/development/python-modules/rendercv-fonts/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "rendercv";
     repo = "rendercv-fonts";
diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
index b81f576584f5..a64ea85fbaf2 100644
--- a/pkgs/development/python-modules/reproject/default.nix
+++ b/pkgs/development/python-modules/reproject/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "0.14.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-U8jqJ5uLVX8zoeQwr14FPNdHACRA4HK65q2TAtRr5Xk=";
diff --git a/pkgs/development/python-modules/result/default.nix b/pkgs/development/python-modules/result/default.nix
index f94b776f3dcd..5e12979c99d3 100644
--- a/pkgs/development/python-modules/result/default.nix
+++ b/pkgs/development/python-modules/result/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.17.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "rustedpy";
     repo = "result";
diff --git a/pkgs/development/python-modules/retry2/default.nix b/pkgs/development/python-modules/retry2/default.nix
index 34494122c1ad..81ae698a4f41 100644
--- a/pkgs/development/python-modules/retry2/default.nix
+++ b/pkgs/development/python-modules/retry2/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.9.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "eSAMTrade";
     repo = "retry";
diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
index 82e00f458316..c271ccdf2f12 100644
--- a/pkgs/development/python-modules/returns/default.nix
+++ b/pkgs/development/python-modules/returns/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.24.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "dry-python";
     repo = "returns";
diff --git a/pkgs/development/python-modules/reverse-geocode/default.nix b/pkgs/development/python-modules/reverse-geocode/default.nix
index 8c87d9b7c5b0..4c7bf6120ee7 100644
--- a/pkgs/development/python-modules/reverse-geocode/default.nix
+++ b/pkgs/development/python-modules/reverse-geocode/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.6.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "reverse_geocode";
     inherit version;
diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
index 25ab4201ffbf..879aee2a1458 100644
--- a/pkgs/development/python-modules/rmrl/default.nix
+++ b/pkgs/development/python-modules/rmrl/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage {
   pname = "rmrl";
   version = "0.2.1-unstable-2023-06-01";
 
-  disabled = pythonOlder "3.10";
-
   pyproject = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/rmscene/default.nix b/pkgs/development/python-modules/rmscene/default.nix
index 8187e5f6a41c..46c482442c48 100644
--- a/pkgs/development/python-modules/rmscene/default.nix
+++ b/pkgs/development/python-modules/rmscene/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "ricklupton";
     repo = "rmscene";
diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
index cd18675e0ed9..032fbb483705 100644
--- a/pkgs/development/python-modules/roombapy/default.nix
+++ b/pkgs/development/python-modules/roombapy/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pschmitt";
     repo = "roombapy";
diff --git a/pkgs/development/python-modules/rtsp-to-webrtc/default.nix b/pkgs/development/python-modules/rtsp-to-webrtc/default.nix
index b889b4826a16..79d2834ddc2f 100644
--- a/pkgs/development/python-modules/rtsp-to-webrtc/default.nix
+++ b/pkgs/development/python-modules/rtsp-to-webrtc/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "rtsp-to-webrtc-client";
diff --git a/pkgs/development/python-modules/rzpipe/default.nix b/pkgs/development/python-modules/rzpipe/default.nix
index bce20efed4d4..d1a49e4e4c30 100644
--- a/pkgs/development/python-modules/rzpipe/default.nix
+++ b/pkgs/development/python-modules/rzpipe/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.6.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-KKqPFMGgsmiYZ0tXTIhhvhLDfm/iV8JcYeVc4akezYc=";
diff --git a/pkgs/development/python-modules/sanix/default.nix b/pkgs/development/python-modules/sanix/default.nix
index fd5636e28e73..293dc68ba6e1 100644
--- a/pkgs/development/python-modules/sanix/default.nix
+++ b/pkgs/development/python-modules/sanix/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.0.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "tomaszsluszniak";
     repo = "sanix_py";
diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index e751ae17f007..478cba0e044f 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
 
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit version;
     pname = "scim2_tester";
diff --git a/pkgs/development/python-modules/screenlogicpy/default.nix b/pkgs/development/python-modules/screenlogicpy/default.nix
index d70c964cf901..c79d3d766626 100644
--- a/pkgs/development/python-modules/screenlogicpy/default.nix
+++ b/pkgs/development/python-modules/screenlogicpy/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.10.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "dieselrabbit";
     repo = "screenlogicpy";
diff --git a/pkgs/development/python-modules/secure/default.nix b/pkgs/development/python-modules/secure/default.nix
index 982e53783f92..01a80889898c 100644
--- a/pkgs/development/python-modules/secure/default.nix
+++ b/pkgs/development/python-modules/secure/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "typeerror";
     repo = "secure.py";
diff --git a/pkgs/development/python-modules/securetar/default.nix b/pkgs/development/python-modules/securetar/default.nix
index 7c38302a6e81..5204205821ad 100644
--- a/pkgs/development/python-modules/securetar/default.nix
+++ b/pkgs/development/python-modules/securetar/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2025.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pvizeli";
     repo = "securetar";
diff --git a/pkgs/development/python-modules/securityreporter/default.nix b/pkgs/development/python-modules/securityreporter/default.nix
index 6397909880a1..214c71b0e128 100644
--- a/pkgs/development/python-modules/securityreporter/default.nix
+++ b/pkgs/development/python-modules/securityreporter/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "dongit-org";
     repo = "python-reporter";
diff --git a/pkgs/development/python-modules/sensorpush-ble/default.nix b/pkgs/development/python-modules/sensorpush-ble/default.nix
index e1985dd660f7..2a9a2e2ffea7 100644
--- a/pkgs/development/python-modules/sensorpush-ble/default.nix
+++ b/pkgs/development/python-modules/sensorpush-ble/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "sensorpush-ble";
diff --git a/pkgs/development/python-modules/simplisafe-python/default.nix b/pkgs/development/python-modules/simplisafe-python/default.nix
index 5d82c65a9608..b00a5a54e0a9 100644
--- a/pkgs/development/python-modules/simplisafe-python/default.nix
+++ b/pkgs/development/python-modules/simplisafe-python/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "2024.01.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bachya";
     repo = "simplisafe-python";
diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index 3f95f9cd081b..73b814e8e63d 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.40.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "NabuCasa";
     repo = "snitun";
diff --git a/pkgs/development/python-modules/socid-extractor/default.nix b/pkgs/development/python-modules/socid-extractor/default.nix
index 1a326732a196..49eaf866f61b 100644
--- a/pkgs/development/python-modules/socid-extractor/default.nix
+++ b/pkgs/development/python-modules/socid-extractor/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.0.27";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "socid-extractor";
diff --git a/pkgs/development/python-modules/spatial-image/default.nix b/pkgs/development/python-modules/spatial-image/default.nix
index bd50198af431..5ca636153580 100644
--- a/pkgs/development/python-modules/spatial-image/default.nix
+++ b/pkgs/development/python-modules/spatial-image/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "spatial-image";
     repo = "spatial-image";
diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
index 8062a08fea5a..d12c310473c9 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -34,8 +34,6 @@ buildPythonPackage rec {
   version = "0.42.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "kvesteri";
     repo = "sqlalchemy-utils";
diff --git a/pkgs/development/python-modules/stravalib/default.nix b/pkgs/development/python-modules/stravalib/default.nix
index d626b1d921bc..2efc97179035 100644
--- a/pkgs/development/python-modules/stravalib/default.nix
+++ b/pkgs/development/python-modules/stravalib/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "stravalib";
     repo = "stravalib";
diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 8db811e095b9..6430426c8ba5 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -47,8 +47,6 @@ buildPythonPackage rec {
   version = "0.275.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry";
diff --git a/pkgs/development/python-modules/stupidartnet/default.nix b/pkgs/development/python-modules/stupidartnet/default.nix
index 2d0b71d72b60..2c0eef4c9047 100644
--- a/pkgs/development/python-modules/stupidartnet/default.nix
+++ b/pkgs/development/python-modules/stupidartnet/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "cpvalente";
     repo = "stupidArtnet";
diff --git a/pkgs/development/python-modules/switchbot-api/default.nix b/pkgs/development/python-modules/switchbot-api/default.nix
index 94812f6f638d..69ca1676d3a9 100644
--- a/pkgs/development/python-modules/switchbot-api/default.nix
+++ b/pkgs/development/python-modules/switchbot-api/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "SeraphicCorp";
     repo = "py-switchbot-api";
diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index 96e4bfff4c5b..902f85da15d6 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "5.13.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "neogeny";
     repo = "TatSu";
diff --git a/pkgs/development/python-modules/tesla-fleet-api/default.nix b/pkgs/development/python-modules/tesla-fleet-api/default.nix
index 3002ed7f6b01..de2598bfc3ff 100644
--- a/pkgs/development/python-modules/tesla-fleet-api/default.nix
+++ b/pkgs/development/python-modules/tesla-fleet-api/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "1.2.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-tesla-fleet-api";
diff --git a/pkgs/development/python-modules/textualeffects/default.nix b/pkgs/development/python-modules/textualeffects/default.nix
index 2add7aa6991c..c6714d46b046 100644
--- a/pkgs/development/python-modules/textualeffects/default.nix
+++ b/pkgs/development/python-modules/textualeffects/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.1.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-hnCTIdSc16v0ftUTeCEwF05vXYXqFplqfDhwnDZGxGM=";
diff --git a/pkgs/development/python-modules/thinqconnect/default.nix b/pkgs/development/python-modules/thinqconnect/default.nix
index 5de2a85ccc2d..37a781fe0ac6 100644
--- a/pkgs/development/python-modules/thinqconnect/default.nix
+++ b/pkgs/development/python-modules/thinqconnect/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.0.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "thinq-connect";
     repo = "pythinqconnect";
diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index b7d5585e8617..e3c11f456894 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "2.16.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "adamchainz";
     repo = "time-machine";
diff --git a/pkgs/development/python-modules/tinytuya/default.nix b/pkgs/development/python-modules/tinytuya/default.nix
index f19031c8fdc1..42c0c3e2ab83 100644
--- a/pkgs/development/python-modules/tinytuya/default.nix
+++ b/pkgs/development/python-modules/tinytuya/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.17.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jasonacox";
     repo = "tinytuya";
diff --git a/pkgs/development/python-modules/toml-adapt/default.nix b/pkgs/development/python-modules/toml-adapt/default.nix
index 8743d876283a..733e1a5b4dad 100644
--- a/pkgs/development/python-modules/toml-adapt/default.nix
+++ b/pkgs/development/python-modules/toml-adapt/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.3.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "firefly-cpp";
     repo = "toml-adapt";
diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
index 79c1d1860437..676202d3444c 100644
--- a/pkgs/development/python-modules/total-connect-client/default.nix
+++ b/pkgs/development/python-modules/total-connect-client/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "2025.1.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "craigjmidwinter";
     repo = "total-connect-client";
diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 4c176538beb0..fdc294ea6363 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.24.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
diff --git a/pkgs/development/python-modules/truststore/default.nix b/pkgs/development/python-modules/truststore/default.nix
index ca3a254d3d37..a2bd6a5096ab 100644
--- a/pkgs/development/python-modules/truststore/default.nix
+++ b/pkgs/development/python-modules/truststore/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.10.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "sethmlarson";
     repo = "truststore";
diff --git a/pkgs/development/python-modules/turrishw/default.nix b/pkgs/development/python-modules/turrishw/default.nix
index 8f5378f6ef4e..1112c89a048e 100644
--- a/pkgs/development/python-modules/turrishw/default.nix
+++ b/pkgs/development/python-modules/turrishw/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "turris-cz";
     repo = "turrishw";
diff --git a/pkgs/development/python-modules/twscrape/default.nix b/pkgs/development/python-modules/twscrape/default.nix
index 4ee385b8b8c9..176b70f454ac 100644
--- a/pkgs/development/python-modules/twscrape/default.nix
+++ b/pkgs/development/python-modules/twscrape/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.17.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "vladkens";
     repo = "twscrape";
diff --git a/pkgs/development/python-modules/typical/default.nix b/pkgs/development/python-modules/typical/default.nix
index 6c59fb927ef5..b162f15038b6 100644
--- a/pkgs/development/python-modules/typical/default.nix
+++ b/pkgs/development/python-modules/typical/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "2.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "seandstewart";
     repo = "typical";
diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 16c8ae1c47c5..7568c8455ecd 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -43,8 +43,6 @@ buildPythonPackage rec {
   version = "7.20.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
diff --git a/pkgs/development/python-modules/unidata-blocks/default.nix b/pkgs/development/python-modules/unidata-blocks/default.nix
index df0f39d9ce77..88c5c294bfb6 100644
--- a/pkgs/development/python-modules/unidata-blocks/default.nix
+++ b/pkgs/development/python-modules/unidata-blocks/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.0.16";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchPypi {
     pname = "unidata_blocks";
     inherit version;
diff --git a/pkgs/development/python-modules/volkszaehler/default.nix b/pkgs/development/python-modules/volkszaehler/default.nix
index a05f22c3958b..a19dad4bd5a0 100644
--- a/pkgs/development/python-modules/volkszaehler/default.nix
+++ b/pkgs/development/python-modules/volkszaehler/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-volkszaehler";
diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index bb630bbe02ed..05ea97eb558c 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.10.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "molobrakos";
     repo = "volvooncall";
diff --git a/pkgs/development/python-modules/withings-sync/default.nix b/pkgs/development/python-modules/withings-sync/default.nix
index e6efbd9c84a5..ed3f52380afd 100644
--- a/pkgs/development/python-modules/withings-sync/default.nix
+++ b/pkgs/development/python-modules/withings-sync/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "4.2.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "jaroslawhartman";
     repo = "withings-sync";
diff --git a/pkgs/development/python-modules/xarray-einstats/default.nix b/pkgs/development/python-modules/xarray-einstats/default.nix
index ae8bd8f8c513..3fa858f08cbd 100644
--- a/pkgs/development/python-modules/xarray-einstats/default.nix
+++ b/pkgs/development/python-modules/xarray-einstats/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "xarray-einstats";
diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index b089e18cb966..eec36c40b106 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "2025.04.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pydata";
     repo = "xarray";
diff --git a/pkgs/development/python-modules/xdg-base-dirs/default.nix b/pkgs/development/python-modules/xdg-base-dirs/default.nix
index c467361a643a..bc6f704a3f11 100644
--- a/pkgs/development/python-modules/xdg-base-dirs/default.nix
+++ b/pkgs/development/python-modules/xdg-base-dirs/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "6.0.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "srstevenson";
     repo = "xdg-base-dirs";
diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index 6c8692ccf9b1..19054964b6d9 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "3.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = "xknx";
diff --git a/pkgs/development/python-modules/yalexs-ble/default.nix b/pkgs/development/python-modules/yalexs-ble/default.nix
index 182fb14eeba9..5ad497c5451d 100644
--- a/pkgs/development/python-modules/yalexs-ble/default.nix
+++ b/pkgs/development/python-modules/yalexs-ble/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "3.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "yalexs-ble";
diff --git a/pkgs/development/python-modules/zeversolar/default.nix b/pkgs/development/python-modules/zeversolar/default.nix
index 2e990d4b528d..d24c3818f976 100644
--- a/pkgs/development/python-modules/zeversolar/default.nix
+++ b/pkgs/development/python-modules/zeversolar/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.3.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "kvanzuijlen";
     repo = "zeversolar";
diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
index d921b1dc7b7a..083e200e6505 100644
--- a/pkgs/servers/mail/mailman/hyperkitty.nix
+++ b/pkgs/servers/mail/mailman/hyperkitty.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.3.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchurl {
     url = "https://gitlab.com/mailman/hyperkitty/-/releases/${version}/downloads/hyperkitty-${version}.tar.gz";
     hash = "sha256-3rWCk37FvJ6pwdXYa/t2pNpCm2Dh/qb9aWTnxmfPFh0=";
diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
index b7be40c88d40..a7e9617eed91 100644
--- a/pkgs/tools/networking/maubot/default.nix
+++ b/pkgs/tools/networking/maubot/default.nix
@@ -44,7 +44,6 @@ let
     pname = "maubot";
     version = "0.5.1";
     format = "setuptools";
-    disabled = python.pythonOlder "3.10";
 
     src = fetchPypi {
       inherit pname version;
