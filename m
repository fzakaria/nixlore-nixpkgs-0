From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{various}: convert all sha256 to hash in fetchFromGitHub
Date: Tue, 13 Oct 2026 08:41:51 +0000
Message-ID: <573526.patch.217b54f5cbbf@nixpkgs.nixlore.dev>
In-Reply-To: <573526@nixpkgs.nixlore.dev>
References: <573526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573526/commits/217b54f5cbbfc5ee3cd8e4036d414a62ad8ff277
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adb-homeassistant/default.nix | 2 +-
 pkgs/development/python-modules/aioemonitor/default.nix       | 2 +-
 pkgs/development/python-modules/aiokef/default.nix            | 2 +-
 pkgs/development/python-modules/anonip/default.nix            | 2 +-
 pkgs/development/python-modules/asn1ate/default.nix           | 2 +-
 pkgs/development/python-modules/asynch/default.nix            | 2 +-
 pkgs/development/python-modules/aw-core/default.nix           | 2 +-
 pkgs/development/python-modules/awslambdaric/default.nix      | 2 +-
 pkgs/development/python-modules/black-macchiato/default.nix   | 2 +-
 pkgs/development/python-modules/bump2version/default.nix      | 2 +-
 pkgs/development/python-modules/camelot/default.nix           | 2 +-
 pkgs/development/python-modules/capturer/default.nix          | 2 +-
 pkgs/development/python-modules/cddlparser/default.nix        | 2 +-
 pkgs/development/python-modules/cgroup-utils/default.nix      | 2 +-
 pkgs/development/python-modules/cliche/default.nix            | 2 +-
 pkgs/development/python-modules/coreschema/default.nix        | 2 +-
 .../python-modules/django-graphiql-debug-toolbar/default.nix  | 2 +-
 .../python-modules/django-logentry-admin/default.nix          | 2 +-
 pkgs/development/python-modules/dlx/default.nix               | 2 +-
 pkgs/development/python-modules/dodgy/default.nix             | 2 +-
 pkgs/development/python-modules/draftjs-exporter/default.nix  | 2 +-
 pkgs/development/python-modules/ds4drv/default.nix            | 2 +-
 pkgs/development/python-modules/echo/default.nix              | 2 +-
 pkgs/development/python-modules/esprima/default.nix           | 2 +-
 pkgs/development/python-modules/expects/default.nix           | 2 +-
 pkgs/development/python-modules/f5-icontrol-rest/default.nix  | 2 +-
 pkgs/development/python-modules/fastdtw/default.nix           | 2 +-
 pkgs/development/python-modules/fastpbkdf2/default.nix        | 2 +-
 pkgs/development/python-modules/finalfusion/default.nix       | 2 +-
 pkgs/development/python-modules/fixerio/default.nix           | 2 +-
 pkgs/development/python-modules/fordpass/default.nix          | 2 +-
 pkgs/development/python-modules/frilouz/default.nix           | 2 +-
 .../python-modules/get-video-properties/default.nix           | 2 +-
 .../development/python-modules/gibberish-detector/default.nix | 2 +-
 pkgs/development/python-modules/git-find-repos/default.nix    | 2 +-
 .../python-modules/google-auth-httplib2/default.nix           | 2 +-
 .../development/python-modules/google-cloud-asset/default.nix | 2 +-
 .../python-modules/google-compute-engine/default.nix          | 2 +-
 .../python-modules/graphql-server-core/default.nix            | 2 +-
 pkgs/development/python-modules/hatch-odoo/default.nix        | 2 +-
 pkgs/development/python-modules/helper/default.nix            | 2 +-
 pkgs/development/python-modules/hlk-sw16/default.nix          | 2 +-
 pkgs/development/python-modules/hocr-tools/default.nix        | 2 +-
 pkgs/development/python-modules/humblewx/default.nix          | 2 +-
 pkgs/development/python-modules/hydrawiser/default.nix        | 2 +-
 pkgs/development/python-modules/imantics/default.nix          | 2 +-
 pkgs/development/python-modules/imaplib2/default.nix          | 2 +-
 pkgs/development/python-modules/imgsize/default.nix           | 2 +-
 pkgs/development/python-modules/interface-meta/default.nix    | 2 +-
 pkgs/development/python-modules/itemdb/default.nix            | 2 +-
 pkgs/development/python-modules/itunespy/default.nix          | 2 +-
 pkgs/development/python-modules/itypes/default.nix            | 2 +-
 pkgs/development/python-modules/jaraco-classes/default.nix    | 2 +-
 pkgs/development/python-modules/javaproperties/default.nix    | 2 +-
 pkgs/development/python-modules/jieba/default.nix             | 2 +-
 pkgs/development/python-modules/jsondate/default.nix          | 2 +-
 pkgs/development/python-modules/jsonstreams/default.nix       | 2 +-
 pkgs/development/python-modules/junit-xml/default.nix         | 2 +-
 pkgs/development/python-modules/justbackoff/default.nix       | 2 +-
 .../python-modules/kaldi-active-grammar/default.nix           | 2 +-
 pkgs/development/python-modules/kaldi-active-grammar/fork.nix | 4 ++--
 pkgs/development/python-modules/keepkey/default.nix           | 2 +-
 pkgs/development/python-modules/keyutils/default.nix          | 2 +-
 pkgs/development/python-modules/kneed/default.nix             | 2 +-
 pkgs/development/python-modules/lightparam/default.nix        | 2 +-
 pkgs/development/python-modules/lineedit/default.nix          | 2 +-
 pkgs/development/python-modules/livereload/default.nix        | 2 +-
 pkgs/development/python-modules/logster/default.nix           | 2 +-
 pkgs/development/python-modules/lomond/default.nix            | 2 +-
 pkgs/development/python-modules/maxcube-api/default.nix       | 2 +-
 pkgs/development/python-modules/mbddns/default.nix            | 2 +-
 pkgs/development/python-modules/mergedeep/default.nix         | 2 +-
 pkgs/development/python-modules/mkdocs-exclude/default.nix    | 2 +-
 pkgs/development/python-modules/mlrose/default.nix            | 2 +-
 pkgs/development/python-modules/mnist/default.nix             | 2 +-
 pkgs/development/python-modules/mock-open/default.nix         | 2 +-
 pkgs/development/python-modules/mock-services/default.nix     | 2 +-
 pkgs/development/python-modules/morphys/default.nix           | 2 +-
 pkgs/development/python-modules/mpldatacursor/default.nix     | 2 +-
 pkgs/development/python-modules/ms-cv/default.nix             | 2 +-
 pkgs/development/python-modules/names/default.nix             | 2 +-
 pkgs/development/python-modules/ndg-httpsclient/default.nix   | 2 +-
 pkgs/development/python-modules/netmap/default.nix            | 2 +-
 pkgs/development/python-modules/nix-kernel/default.nix        | 2 +-
 pkgs/development/python-modules/nplusone/default.nix          | 2 +-
 pkgs/development/python-modules/openrouteservice/default.nix  | 2 +-
 pkgs/development/python-modules/orvibo/default.nix            | 2 +-
 pkgs/development/python-modules/pa-ringbuffer/default.nix     | 2 +-
 pkgs/development/python-modules/path-and-address/default.nix  | 2 +-
 pkgs/development/python-modules/pdunehd/default.nix           | 2 +-
 pkgs/development/python-modules/permissionedforms/default.nix | 2 +-
 pkgs/development/python-modules/piexif/default.nix            | 2 +-
 pkgs/development/python-modules/pijuice/default.nix           | 2 +-
 pkgs/development/python-modules/pinboard/default.nix          | 2 +-
 pkgs/development/python-modules/playsound/default.nix         | 2 +-
 pkgs/development/python-modules/plexauth/default.nix          | 2 +-
 pkgs/development/python-modules/plyer/default.nix             | 2 +-
 pkgs/development/python-modules/pmdsky-debug-py/default.nix   | 2 +-
 pkgs/development/python-modules/property-manager/default.nix  | 2 +-
 pkgs/development/python-modules/prox-tv/default.nix           | 2 +-
 pkgs/development/python-modules/psautohint/default.nix        | 2 +-
 pkgs/development/python-modules/purepng/default.nix           | 2 +-
 pkgs/development/python-modules/pvextractor/default.nix       | 2 +-
 .../development/python-modules/py-expression-eval/default.nix | 2 +-
 pkgs/development/python-modules/py-nightscout/default.nix     | 2 +-
 pkgs/development/python-modules/py-ubjson/default.nix         | 2 +-
 pkgs/development/python-modules/pyaehw4a1/default.nix         | 2 +-
 pkgs/development/python-modules/pyarlo/default.nix            | 2 +-
 pkgs/development/python-modules/pycuda/compyte.nix            | 2 +-
 pkgs/development/python-modules/pydes/default.nix             | 2 +-
 pkgs/development/python-modules/pyeverlights/default.nix      | 2 +-
 pkgs/development/python-modules/pyevmasm/default.nix          | 2 +-
 pkgs/development/python-modules/pyflexit/default.nix          | 2 +-
 pkgs/development/python-modules/pyflic/default.nix            | 2 +-
 pkgs/development/python-modules/pyftgl/default.nix            | 2 +-
 pkgs/development/python-modules/pygnmi/default.nix            | 2 +-
 pkgs/development/python-modules/pyldavis/default.nix          | 2 +-
 pkgs/development/python-modules/pylev/default.nix             | 2 +-
 pkgs/development/python-modules/pylint-celery/default.nix     | 2 +-
 pkgs/development/python-modules/pyls-flake8/default.nix       | 2 +-
 pkgs/development/python-modules/pyls-isort/default.nix        | 2 +-
 pkgs/development/python-modules/pyls-spyder/default.nix       | 2 +-
 pkgs/development/python-modules/pymata-express/default.nix    | 2 +-
 pkgs/development/python-modules/pymeteireann/default.nix      | 2 +-
 pkgs/development/python-modules/pynut2/default.nix            | 2 +-
 pkgs/development/python-modules/pyphotonfile/default.nix      | 2 +-
 pkgs/development/python-modules/pypubsub/default.nix          | 2 +-
 pkgs/development/python-modules/pyroma/default.nix            | 2 +-
 pkgs/development/python-modules/pysc2/default.nix             | 2 +-
 pkgs/development/python-modules/pysensors/default.nix         | 2 +-
 pkgs/development/python-modules/pyspf/default.nix             | 2 +-
 pkgs/development/python-modules/pyspinel/default.nix          | 2 +-
 pkgs/development/python-modules/pysrt/default.nix             | 2 +-
 pkgs/development/python-modules/pysvg-py3/default.nix         | 2 +-
 .../python-modules/pytest-error-for-skips/default.nix         | 2 +-
 pkgs/development/python-modules/pytest-factoryboy/default.nix | 2 +-
 pkgs/development/python-modules/pytest-freezegun/default.nix  | 2 +-
 pkgs/development/python-modules/pytest-pytestrail/default.nix | 2 +-
 pkgs/development/python-modules/pytest-tornasync/default.nix  | 2 +-
 pkgs/development/python-modules/pytest-vcr/default.nix        | 2 +-
 pkgs/development/python-modules/python-constraint/default.nix | 2 +-
 pkgs/development/python-modules/python-doi/default.nix        | 2 +-
 pkgs/development/python-modules/python-ev3dev2/default.nix    | 2 +-
 pkgs/development/python-modules/python-i18n/default.nix       | 2 +-
 .../python-modules/python-twitch-client/default.nix           | 2 +-
 pkgs/development/python-modules/python-twitter/default.nix    | 2 +-
 .../development/python-modules/python-xmp-toolkit/default.nix | 2 +-
 pkgs/development/python-modules/pythonegardia/default.nix     | 2 +-
 pkgs/development/python-modules/pytm/default.nix              | 2 +-
 pkgs/development/python-modules/pytun/default.nix             | 2 +-
 pkgs/development/python-modules/pyu2f/default.nix             | 2 +-
 pkgs/development/python-modules/pyuseragents/default.nix      | 2 +-
 pkgs/development/python-modules/pyuv/default.nix              | 2 +-
 pkgs/development/python-modules/pyversasense/default.nix      | 2 +-
 pkgs/development/python-modules/pyvolumio/default.nix         | 2 +-
 pkgs/development/python-modules/pyzbar/default.nix            | 2 +-
 pkgs/development/python-modules/qreactor/default.nix          | 2 +-
 pkgs/development/python-modules/radiotherm/default.nix        | 2 +-
 .../python-modules/range-typed-integers/default.nix           | 2 +-
 pkgs/development/python-modules/ratelimit/default.nix         | 2 +-
 pkgs/development/python-modules/raven/default.nix             | 2 +-
 pkgs/development/python-modules/readlike/default.nix          | 2 +-
 pkgs/development/python-modules/recline/default.nix           | 2 +-
 pkgs/development/python-modules/recommonmark/default.nix      | 2 +-
 pkgs/development/python-modules/reparser/default.nix          | 2 +-
 pkgs/development/python-modules/roku/default.nix              | 2 +-
 pkgs/development/python-modules/rxv/default.nix               | 2 +-
 pkgs/development/python-modules/sacremoses/default.nix        | 2 +-
 pkgs/development/python-modules/scienceplots/default.nix      | 2 +-
 .../development/python-modules/scikit-learn-extra/default.nix | 2 +-
 pkgs/development/python-modules/scikit-tda/default.nix        | 2 +-
 pkgs/development/python-modules/segments/default.nix          | 2 +-
 pkgs/development/python-modules/seqeval/default.nix           | 2 +-
 .../python-modules/simple-websocket-server/default.nix        | 2 +-
 pkgs/development/python-modules/simpleaudio/default.nix       | 2 +-
 pkgs/development/python-modules/simplebayes/default.nix       | 2 +-
 pkgs/development/python-modules/simplehound/default.nix       | 2 +-
 pkgs/development/python-modules/simplenote/default.nix        | 2 +-
 pkgs/development/python-modules/skidl/default.nix             | 2 +-
 pkgs/development/python-modules/skytemple-icons/default.nix   | 2 +-
 .../python-modules/somfy-mylink-synergy/default.nix           | 2 +-
 pkgs/development/python-modules/sparklines/default.nix        | 2 +-
 .../python-modules/sphinx-better-theme/default.nix            | 2 +-
 .../python-modules/sphinx-markdown-parser/default.nix         | 2 +-
 pkgs/development/python-modules/stups-cli-support/default.nix | 2 +-
 pkgs/development/python-modules/stups-fullstop/default.nix    | 2 +-
 pkgs/development/python-modules/stups-tokens/default.nix      | 2 +-
 pkgs/development/python-modules/stups-zign/default.nix        | 2 +-
 pkgs/development/python-modules/syncer/default.nix            | 2 +-
 pkgs/development/python-modules/tailer/default.nix            | 2 +-
 pkgs/development/python-modules/telfhash/default.nix          | 2 +-
 pkgs/development/python-modules/tellduslive/default.nix       | 2 +-
 pkgs/development/python-modules/termplotlib/default.nix       | 2 +-
 pkgs/development/python-modules/test-tube/default.nix         | 2 +-
 pkgs/development/python-modules/timeslot/default.nix          | 2 +-
 pkgs/development/python-modules/tunigo/default.nix            | 2 +-
 pkgs/development/python-modules/unasync/default.nix           | 2 +-
 pkgs/development/python-modules/unpaddedbase64/default.nix    | 2 +-
 pkgs/development/python-modules/upnpy/default.nix             | 2 +-
 pkgs/development/python-modules/urlpy/default.nix             | 2 +-
 pkgs/development/python-modules/versiontag/default.nix        | 2 +-
 pkgs/development/python-modules/viewstate/default.nix         | 2 +-
 pkgs/development/python-modules/xvfbwrapper/default.nix       | 2 +-
 pkgs/development/python-modules/yowsup/default.nix            | 2 +-
 204 files changed, 205 insertions(+), 205 deletions(-)

diff --git a/pkgs/development/python-modules/adb-homeassistant/default.nix b/pkgs/development/python-modules/adb-homeassistant/default.nix
index bb2f561b71d4..3d21ea7b557f 100644
--- a/pkgs/development/python-modules/adb-homeassistant/default.nix
+++ b/pkgs/development/python-modules/adb-homeassistant/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage {
     owner = "JeffLIrion";
     repo = "python-adb";
     rev = "5949bf432307cbba7128e84d7bc6add7f054a078";
-    sha256 = "0s3fazvbzchn1fsvjrd1jl8w9y4dvvgq6q8m8p5lr2gri0npr581";
+    hash = "sha256-AZV8LYj5iUzLRRVhg9/ejfjEEZWhZbm1Cxayv/ZXbmg=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/aioemonitor/default.nix b/pkgs/development/python-modules/aioemonitor/default.nix
index 90fb878c1fce..0dd0a464f97e 100644
--- a/pkgs/development/python-modules/aioemonitor/default.nix
+++ b/pkgs/development/python-modules/aioemonitor/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "bdraco";
     repo = "aioemonitor";
     rev = "v${finalAttrs.version}";
-    sha256 = "0h8zqqy8v8r1fl9bp3m8icr2sy44p0mbfl1hbb0zni17r9r50dhn";
+    hash = "sha256-FjZQcsonRPvBWjBQtyq4hHgtMouojrsSdSGjjTzGH0E=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/aiokef/default.nix b/pkgs/development/python-modules/aiokef/default.nix
index 857668cc2500..6ddeca7eed04 100644
--- a/pkgs/development/python-modules/aiokef/default.nix
+++ b/pkgs/development/python-modules/aiokef/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "basnijholt";
     repo = "aiokef";
     tag = "v${finalAttrs.version}";
-    sha256 = "0ms0dwrpj80w55svcppbnp7vyl5ipnjfp1c436k5c7pph4q5pxk9";
+    hash = "sha256-afZbMIH3HlamGYSF66S9sVC/z7XrXrZ1KRwgeTNvQFc=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/anonip/default.nix b/pkgs/development/python-modules/anonip/default.nix
index 6b37529323aa..2a4229a24ee9 100644
--- a/pkgs/development/python-modules/anonip/default.nix
+++ b/pkgs/development/python-modules/anonip/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DigitaleGesellschaft";
     repo = "Anonip";
     tag = "v${finalAttrs.version}";
-    sha256 = "0cssdcridadjzichz1vv1ng7jwphqkn8ihh83hpz9mcjmxyb94qc";
+    hash = "sha256-DJO0fK+S1fQvHAjCiOzE8HJ5ng17hw9Z/LKpFjNrWjM=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
index 0a54896521f0..8e74fcadb128 100644
--- a/pkgs/development/python-modules/asn1ate/default.nix
+++ b/pkgs/development/python-modules/asn1ate/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   version = "0.6";
 
   src = fetchFromGitHub {
-    sha256 = "1p8hv4gsyqsdr0gafcq497n52pybiqmc22di8ai4nsj60fv0km45";
+    hash = "sha256-hdQJtgNGakuiQrEJwSqOy19R7EkEM6ceyE1jrx/ZEN0=";
     rev = "v${version}";
     owner = "schneider-electric";
     repo = "asn1ate";
diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
index bcf7eda66130..ef360881b2d7 100644
--- a/pkgs/development/python-modules/asynch/default.nix
+++ b/pkgs/development/python-modules/asynch/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "long2ice";
     repo = "asynch";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-iLhhk7EiNHMVzxlw7HWjS00GwZ8cRXPz3jih1edWde4=";
+    hash = "sha256-iLhhk7EiNHMVzxlw7HWjS00GwZ8cRXPz3jih1edWde4=";
   };
 
   disabled = pythonOlder "3.11";
diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
index a8ab38ea16f9..4bad16b4d458 100644
--- a/pkgs/development/python-modules/aw-core/default.nix
+++ b/pkgs/development/python-modules/aw-core/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "ActivityWatch";
     repo = "aw-core";
     rev = "v${version}";
-    sha256 = "sha256-bKxf+fqm+6V3JgDluKVpqq5hRL3Z+x8SHMRQmNe8vUA=";
+    hash = "sha256-bKxf+fqm+6V3JgDluKVpqq5hRL3Z+x8SHMRQmNe8vUA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
index 3ace40cff36d..c61fc8e80fed 100644
--- a/pkgs/development/python-modules/awslambdaric/default.nix
+++ b/pkgs/development/python-modules/awslambdaric/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "aws-lambda-python-runtime-interface-client";
     tag = version;
-    sha256 = "sha256-TePJeZ9SzJPjZ+oNOQXfQ2Eh133ihdHS6Rc/kJr5lgE=";
+    hash = "sha256-TePJeZ9SzJPjZ+oNOQXfQ2Eh133ihdHS6Rc/kJr5lgE=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
index 8d6ac3ef510e..cba1950a0cac 100644
--- a/pkgs/development/python-modules/black-macchiato/default.nix
+++ b/pkgs/development/python-modules/black-macchiato/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "wbolster";
     repo = "black-macchiato";
     rev = finalAttrs.version;
-    sha256 = "0lc9w50nlbmlzj44krk7kxcia202fhybbnwfh77xixlc7vb4rayl";
+    hash = "sha256-1KtM1j6M9tjPgY7btTx0AggVWZ9n5kmI/LQuakHhiVE=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/bump2version/default.nix b/pkgs/development/python-modules/bump2version/default.nix
index 08938e6d63c9..18e02733c7cf 100644
--- a/pkgs/development/python-modules/bump2version/default.nix
+++ b/pkgs/development/python-modules/bump2version/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "c4urself";
     repo = "bump2version";
     tag = "v${version}";
-    sha256 = "sha256-j6HKi3jTwSgGBrA8PCJJNg+yQqRMo1aqaLgPGf4KAKU=";
+    hash = "sha256-j6HKi3jTwSgGBrA8PCJJNg+yQqRMo1aqaLgPGf4KAKU=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
index 1f95916baff0..71f43c8ec9b1 100644
--- a/pkgs/development/python-modules/camelot/default.nix
+++ b/pkgs/development/python-modules/camelot/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "camelot-dev";
     repo = "camelot";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-msf49Vt0IlwUNTvLIqTWKlMfcFB0LnvGGf7vReqhJec=";
+    hash = "sha256-msf49Vt0IlwUNTvLIqTWKlMfcFB0LnvGGf7vReqhJec=";
   };
 
   patches = [ ./ghostscript.patch ];
diff --git a/pkgs/development/python-modules/capturer/default.nix b/pkgs/development/python-modules/capturer/default.nix
index a7cdbb001720..a4e6e402d382 100644
--- a/pkgs/development/python-modules/capturer/default.nix
+++ b/pkgs/development/python-modules/capturer/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "xolox";
     repo = "python-capturer";
     rev = version;
-    sha256 = "0fwrxa049gzin5dck7fvwhdp1856jrn0d7mcjcjsd7ndqvhgvjj1";
+    hash = "sha256-Qcr94MbNnqYlk6yeBmyWpqBwG+TbnclasfG/RIDqmTs=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/cddlparser/default.nix b/pkgs/development/python-modules/cddlparser/default.nix
index c9442bdb9362..7e885d217745 100644
--- a/pkgs/development/python-modules/cddlparser/default.nix
+++ b/pkgs/development/python-modules/cddlparser/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "tidoust";
     repo = "cddlparser";
     tag = "v${version}";
-    sha256 = "sha256-LcIxU77bYpsuE4j1QgzdD3d7CO/EUEA9xwn+uIV68Oc=";
+    hash = "sha256-LcIxU77bYpsuE4j1QgzdD3d7CO/EUEA9xwn+uIV68Oc=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
index 17047a321389..03fb71e95be3 100644
--- a/pkgs/development/python-modules/cgroup-utils/default.nix
+++ b/pkgs/development/python-modules/cgroup-utils/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "peo3";
     repo = "cgroup-utils";
     rev = "v${version}";
-    sha256 = "0qnbn8cnq8m14s8s1hcv25xjd55dyb6yy54l5vc7sby5xzzp11fq";
+    hash = "sha256-2IVw/+/FL33YLpQU783yrZQmexGbwaCRJqEibBmyy2I=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/cliche/default.nix b/pkgs/development/python-modules/cliche/default.nix
index d7ccb36e2e12..d20a70ee0a96 100644
--- a/pkgs/development/python-modules/cliche/default.nix
+++ b/pkgs/development/python-modules/cliche/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage {
     owner = "kootenpv";
     repo = "cliche";
     rev = "80a9ae2e90f4493880b669d5db51f1d4038589df"; # no tags
-    sha256 = "sha256-7/icSneLQzwdkRL/mS4RjsgnKa6YIVvGCmdS6pB6r5Y=";
+    hash = "sha256-7/icSneLQzwdkRL/mS4RjsgnKa6YIVvGCmdS6pB6r5Y=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/coreschema/default.nix b/pkgs/development/python-modules/coreschema/default.nix
index b9538caac7db..9b636ef8d989 100644
--- a/pkgs/development/python-modules/coreschema/default.nix
+++ b/pkgs/development/python-modules/coreschema/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     repo = "python-coreschema";
     owner = "core-api";
     rev = version;
-    sha256 = "027pc753mkgbb3r1v1x7dsdaarq93drx0f79ppvw9pfkcjcq6wb1";
+    hash = "sha256-YXGDmWTT3cT3vek40HMbCWelmm6nhx3yWOvNOsph9wg=";
   };
 
   propagatedBuildInputs = [ jinja2 ];
diff --git a/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix b/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
index e123728b057f..891b2ce5cb11 100644
--- a/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
+++ b/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "flavors";
     repo = "django-graphiql-debug-toolbar";
     rev = version;
-    sha256 = "0fikr7xl786jqfkjdifymqpqnxy4qj8g3nlkgfm24wwq0za719dw";
+    hash = "sha256-vKVw1AeYcyKqe5Pa8ZDExHeLL67exSanw9KgQ/vJMzo=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/django-logentry-admin/default.nix b/pkgs/development/python-modules/django-logentry-admin/default.nix
index cf6a575c3567..959d8ed4a7c2 100644
--- a/pkgs/development/python-modules/django-logentry-admin/default.nix
+++ b/pkgs/development/python-modules/django-logentry-admin/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "yprez";
     repo = "django-logentry-admin";
     rev = "v${version}";
-    sha256 = "1bndxgvisw8kk52zfdifvly6dl4833wqilxf77pg473172yaf5gq";
+    hash = "sha256-+BWnvDhhHPLuOa7TiPkYiNBmPN0uNvdFmRNxHffrza4=";
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/dlx/default.nix b/pkgs/development/python-modules/dlx/default.nix
index 55cdb3f7ffc4..252a86a07ea1 100644
--- a/pkgs/development/python-modules/dlx/default.nix
+++ b/pkgs/development/python-modules/dlx/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage {
     owner = "sraaphorst";
     repo = "dlx_python";
     rev = "02d1ed534df60513095633da07e67a6593b9e9b4";
-    sha256 = "0c6dblbypwmx6yrk9qxp157m3cd7lq3j411ifr3shscv1igxv5hk";
+    hash = "sha256-E5bdXwybaahHdjEEIgemp7FRTwm34zSzN73y6xddzTA=";
   };
 
   # No test suite, so just run an example
diff --git a/pkgs/development/python-modules/dodgy/default.nix b/pkgs/development/python-modules/dodgy/default.nix
index 882a9e7ef95f..26c1ac2b0d0e 100644
--- a/pkgs/development/python-modules/dodgy/default.nix
+++ b/pkgs/development/python-modules/dodgy/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "prospector-dev";
     repo = "dodgy";
     rev = version;
-    sha256 = "0ywwjpz0p6ls3hp1lndjr9ql6s5lkj7dgpll1h87w04kwan70j0x";
+    hash = "sha256-HUhwrOKTAH4QDJTe146ctGhDccqyWRouHJqaC/6VnHs=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/draftjs-exporter/default.nix b/pkgs/development/python-modules/draftjs-exporter/default.nix
index 35315a9623ae..e925a2173587 100644
--- a/pkgs/development/python-modules/draftjs-exporter/default.nix
+++ b/pkgs/development/python-modules/draftjs-exporter/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     repo = "draftjs_exporter";
     owner = "springload";
     tag = "v${version}";
-    sha256 = "sha256-AR8CK75UdtEThE68WSE6DFSqryI509GTW1fBl1SL29w=";
+    hash = "sha256-AR8CK75UdtEThE68WSE6DFSqryI509GTW1fBl1SL29w=";
   };
 
   optional-dependencies = {
diff --git a/pkgs/development/python-modules/ds4drv/default.nix b/pkgs/development/python-modules/ds4drv/default.nix
index d4ebc468f9ef..a7e78e3e9a54 100644
--- a/pkgs/development/python-modules/ds4drv/default.nix
+++ b/pkgs/development/python-modules/ds4drv/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "chrippa";
     repo = "ds4drv";
     rev = "v${version}";
-    sha256 = "0vinpla0apizzykcyfis79mrm1i6fhns83nkzw85svypdhkx2g8v";
+    hash = "sha256-Gz3RJ2zXb10Q/9MOpC10Joaaazo6Os+m/z9eBRS9Nm4=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index 12450ff696fc..894aa89561a1 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "glue-viz";
     repo = "echo";
     tag = "v${version}";
-    sha256 = "sha256-36uT2FpOzwuNMM4GhlTuYCSo8j7waIQgWOCN6maKaiY=";
+    hash = "sha256-36uT2FpOzwuNMM4GhlTuYCSo8j7waIQgWOCN6maKaiY=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/esprima/default.nix b/pkgs/development/python-modules/esprima/default.nix
index 249388deaa02..d6337d112e69 100644
--- a/pkgs/development/python-modules/esprima/default.nix
+++ b/pkgs/development/python-modules/esprima/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "Kronuz";
     repo = "esprima-python";
     rev = "v${version}";
-    sha256 = "WtkPCReXhxyr6pOzE9gsdIeBlLk+nSnbxkS3OowEaHo=";
+    hash = "sha256-WtkPCReXhxyr6pOzE9gsdIeBlLk+nSnbxkS3OowEaHo=";
   };
 
   nativeCheckInputs = [ pytest8_3CheckHook ];
diff --git a/pkgs/development/python-modules/expects/default.nix b/pkgs/development/python-modules/expects/default.nix
index 61d781f1833b..6ba33e34a382 100644
--- a/pkgs/development/python-modules/expects/default.nix
+++ b/pkgs/development/python-modules/expects/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "jaimegildesagredo";
     repo = "expects";
     rev = "v${version}";
-    sha256 = "0mk1mhh8n9ly820krkhazn1w96f10vmgh21y2wr44sn8vwr4ngyy";
+    hash = "sha256-3j9LMt/IakIyFz4I+OoGwZnEg/0KzjyBQJ4miyCsYVY=";
   };
 
   # mamba is used as test runner. Not available and should not be used as
diff --git a/pkgs/development/python-modules/f5-icontrol-rest/default.nix b/pkgs/development/python-modules/f5-icontrol-rest/default.nix
index b09670e69817..16eedae39a24 100644
--- a/pkgs/development/python-modules/f5-icontrol-rest/default.nix
+++ b/pkgs/development/python-modules/f5-icontrol-rest/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "F5Networks";
     repo = "f5-icontrol-rest-python";
     tag = "v${version}";
-    sha256 = "sha256-asAFIRoc2zll8a8gMMt4ZRQILhMAes8wf3PGwG5wF9c=";
+    hash = "sha256-asAFIRoc2zll8a8gMMt4ZRQILhMAes8wf3PGwG5wF9c=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/fastdtw/default.nix b/pkgs/development/python-modules/fastdtw/default.nix
index 2434ac312b9a..9d9175e2f07c 100644
--- a/pkgs/development/python-modules/fastdtw/default.nix
+++ b/pkgs/development/python-modules/fastdtw/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "slaypni";
     repo = "fastdtw";
     rev = "v${version}";
-    sha256 = "0irc5x4ahfp7f7q4ic97qa898s2awi0vdjznahxrfjirn8b157dw";
+    hash = "sha256-vJ0SFrI5Spc7VPbLtkHkSmiUkMInsUjwcec6qEgvLEc=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/fastpbkdf2/default.nix b/pkgs/development/python-modules/fastpbkdf2/default.nix
index c81240a916cc..07cde1f269a4 100644
--- a/pkgs/development/python-modules/fastpbkdf2/default.nix
+++ b/pkgs/development/python-modules/fastpbkdf2/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "Ayrx";
     repo = "python-fastpbkdf2";
     rev = "v${version}";
-    sha256 = "1hvvlk3j28i6nswb6gy3mq7278nq0mgfnpxh1rv6jvi7xhd7qmlc";
+    hash = "sha256-jFZ8Guwnbml2DrBf614F2KIjDq7DP7O4tiYiIceke8M=";
   };
 
   buildInputs = [ openssl ];
diff --git a/pkgs/development/python-modules/finalfusion/default.nix b/pkgs/development/python-modules/finalfusion/default.nix
index f39e7e7970a5..ab11cf20b470 100644
--- a/pkgs/development/python-modules/finalfusion/default.nix
+++ b/pkgs/development/python-modules/finalfusion/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "finalfusion";
     repo = "finalfusion-python";
     rev = version;
-    sha256 = "0pwzflamxqvpl1wcz0zbhhd6aa4xn18rmza6rggaic3ckidhyrh4";
+    hash = "sha256-BGYPW5xssKjey0b9mlGwnShlGoTrg894oHfjXhV1n18=";
   };
 
   nativeBuildInputs = [ cython ];
diff --git a/pkgs/development/python-modules/fixerio/default.nix b/pkgs/development/python-modules/fixerio/default.nix
index 12836e3119ef..2d67fcd0166c 100644
--- a/pkgs/development/python-modules/fixerio/default.nix
+++ b/pkgs/development/python-modules/fixerio/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "amatellanes";
     repo = "fixerio";
     rev = "v${version}";
-    sha256 = "009h1mys175xdyznn5bl980vly40544s4ph1zcgqwg2i2ic93gvb";
+    hash = "sha256-a7+RWBRRPI4f+wFeogkpgHi6AUp0FWu/b72coH0NMAE=";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/fordpass/default.nix b/pkgs/development/python-modules/fordpass/default.nix
index 5846e86a8107..f3f31c434a0b 100644
--- a/pkgs/development/python-modules/fordpass/default.nix
+++ b/pkgs/development/python-modules/fordpass/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "clarkd";
     repo = "fordpass-python";
     rev = version;
-    sha256 = "0i1dlswxc2bv1smc5d4r1adbxbl7sgr1swh2cjfajp73vs43xa0m";
+    hash = "sha256-Fag+iN7jXKmcZAJyHfLTh66+mgqZtMKqDnsJ1rmmLUQ=";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/frilouz/default.nix b/pkgs/development/python-modules/frilouz/default.nix
index 5fc838c2ccab..58ab6baf8e7f 100644
--- a/pkgs/development/python-modules/frilouz/default.nix
+++ b/pkgs/development/python-modules/frilouz/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "QuantStack";
     repo = "frilouz";
     rev = version;
-    sha256 = "0w2qzi4zb10r9iw64151ay01vf0yzyhh0bsjkx1apxp8fs15cdiw";
+    hash = "sha256-PDZWgnbo9qtCn1IvAKH/HrgdgFehBGJ4TBmE9Un8WHA=";
   };
 
   nativeCheckInputs = [ astunparse ];
diff --git a/pkgs/development/python-modules/get-video-properties/default.nix b/pkgs/development/python-modules/get-video-properties/default.nix
index 55628d781f5a..f6198c498d86 100644
--- a/pkgs/development/python-modules/get-video-properties/default.nix
+++ b/pkgs/development/python-modules/get-video-properties/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage {
     owner = "mvasilkov";
     repo = "python-get-video-properties";
     rev = "944c68addbc27e320ebc6313d3f016fb69b5e880";
-    sha256 = "18aslx7amaiw31bl9gambmvzry7hp5nqab6kgp8sg3mz9ih4lzal";
+    hash = "sha256-VH1KYEy/jqfRfdMshW258Pj8d11VvURXGDyqqk6nWqE=";
   };
 
   # no tests
diff --git a/pkgs/development/python-modules/gibberish-detector/default.nix b/pkgs/development/python-modules/gibberish-detector/default.nix
index 6a0bf85180c2..522a7fcb4224 100644
--- a/pkgs/development/python-modules/gibberish-detector/default.nix
+++ b/pkgs/development/python-modules/gibberish-detector/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "domanchi";
     repo = "gibberish-detector";
     rev = "v${finalAttrs.version}";
-    sha256 = "1si0fkpnk9vjkwl31sq5jkyv3rz8a5f2nh3xq7591j9wv2b6dn0b";
+    hash = "sha256-C9hmltg8yZDKwX1AK1xR6Oex/ZQF6zAon3Knae90IOo=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/git-find-repos/default.nix b/pkgs/development/python-modules/git-find-repos/default.nix
index e34c406d302b..a0831d2aee70 100644
--- a/pkgs/development/python-modules/git-find-repos/default.nix
+++ b/pkgs/development/python-modules/git-find-repos/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "acroz";
     repo = "git-find-repos";
     rev = version;
-    sha256 = "sha256-+MiCMgIakpJaWWdN2grerlPbPAnfIXuclvRw8XQ1YiI=";
+    hash = "sha256-+MiCMgIakpJaWWdN2grerlPbPAnfIXuclvRw8XQ1YiI=";
   };
 
   build-system = [ setuptools-scm ];
diff --git a/pkgs/development/python-modules/google-auth-httplib2/default.nix b/pkgs/development/python-modules/google-auth-httplib2/default.nix
index 16aa508c60e0..434eaeda88d4 100644
--- a/pkgs/development/python-modules/google-auth-httplib2/default.nix
+++ b/pkgs/development/python-modules/google-auth-httplib2/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "googleapis";
     repo = "google-auth-library-python-httplib2";
     tag = "v${version}";
-    sha256 = "sha256-NXz2oqbNVGTWOECH+Ly9v/CMxbhygFZhlHRHrnYLhCg=";
+    hash = "sha256-NXz2oqbNVGTWOECH+Ly9v/CMxbhygFZhlHRHrnYLhCg=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/google-cloud-asset/default.nix b/pkgs/development/python-modules/google-cloud-asset/default.nix
index bb9ff10d3b86..3720dd51fe15 100644
--- a/pkgs/development/python-modules/google-cloud-asset/default.nix
+++ b/pkgs/development/python-modules/google-cloud-asset/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-asset-v${finalAttrs.version}";
-    sha256 = "sha256-M/7uDWWz4YCfxa4gyM9BaAo10iyTMvtR2MhNpdFYnis=";
+    hash = "sha256-M/7uDWWz4YCfxa4gyM9BaAo10iyTMvtR2MhNpdFYnis=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-asset";
diff --git a/pkgs/development/python-modules/google-compute-engine/default.nix b/pkgs/development/python-modules/google-compute-engine/default.nix
index 26a2fea8ad55..f8e0696a4f56 100644
--- a/pkgs/development/python-modules/google-compute-engine/default.nix
+++ b/pkgs/development/python-modules/google-compute-engine/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "GoogleCloudPlatform";
     repo = "compute-image-packages";
     rev = version;
-    sha256 = "08cy0jd463kng6hwbd3nfldsp4dpd2lknlvdm88cq795wy0kh4wp";
+    hash = "sha256-lxM4geclHcwQqm1TO6lot5GrG3V2tMWheXYOQ5oEniE=";
   };
 
   buildInputs = [ bash ];
diff --git a/pkgs/development/python-modules/graphql-server-core/default.nix b/pkgs/development/python-modules/graphql-server-core/default.nix
index fbe5d0557ffd..3b0136326704 100644
--- a/pkgs/development/python-modules/graphql-server-core/default.nix
+++ b/pkgs/development/python-modules/graphql-server-core/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "graphql-python";
     repo = "graphql-server-core";
     rev = "v${version}";
-    sha256 = "1w3biv2za2m1brwjy0z049c2m94gm1zfwxzgc6lwrsci724jv9fr";
+    hash = "sha256-2aUtiTiR6cypYe937n6oj6QqWCLgAy95XqEK9cWOa/A=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/hatch-odoo/default.nix b/pkgs/development/python-modules/hatch-odoo/default.nix
index f11adc8c8513..80d072fb4973 100644
--- a/pkgs/development/python-modules/hatch-odoo/default.nix
+++ b/pkgs/development/python-modules/hatch-odoo/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "acsone";
     repo = "hatch-odoo";
     tag = version;
-    sha256 = "sha256-I3jaiG0Xu8B34q30p7zTs+FeBXUQiPKTAJLSVxE9gYE=";
+    hash = "sha256-I3jaiG0Xu8B34q30p7zTs+FeBXUQiPKTAJLSVxE9gYE=";
   };
 
   buildInputs = [ hatch-vcs ];
diff --git a/pkgs/development/python-modules/helper/default.nix b/pkgs/development/python-modules/helper/default.nix
index 2ebf33e32ae6..f2ae49532f95 100644
--- a/pkgs/development/python-modules/helper/default.nix
+++ b/pkgs/development/python-modules/helper/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "gmr";
     repo = "helper";
     rev = version;
-    sha256 = "0zypjv8rncvrsgl200v7d3bn08gs48dwqvgamfqv71h07cj6zngp";
+    hash = "sha256-99lvJDsAhrOxq+ptzBsi+iFg12hnAyDo03kzm9GW138=";
   };
 
   propagatedBuildInputs = [ pyyaml ];
diff --git a/pkgs/development/python-modules/hlk-sw16/default.nix b/pkgs/development/python-modules/hlk-sw16/default.nix
index 89225e349534..ef4e073e8547 100644
--- a/pkgs/development/python-modules/hlk-sw16/default.nix
+++ b/pkgs/development/python-modules/hlk-sw16/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "jameshilliard";
     repo = "hlk-sw16";
     rev = version;
-    sha256 = "010s85nr6xn89i8yvdagg72a97dh1v2pyfqa33v76p9p8xbgh8dz";
+    hash = "sha256-vyH4Vkc3XXP2GAo7f8UOsJ2kxHlPte1RTMh2k21BGgQ=";
   };
 
   # no tests implemented
diff --git a/pkgs/development/python-modules/hocr-tools/default.nix b/pkgs/development/python-modules/hocr-tools/default.nix
index 1da64785e6ec..f3b82bf15747 100644
--- a/pkgs/development/python-modules/hocr-tools/default.nix
+++ b/pkgs/development/python-modules/hocr-tools/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "ocropus";
     repo = "hocr-tools";
     rev = "v${version}";
-    sha256 = "14f9hkp7pr677085w8iidwd0la9cjzy3pyj3rdg9b03nz9pc0w6p";
+    hash = "sha256-13DAbvp2gJVey0P6O/yXLCkKGm8xIl4QOMfke+6EyZE=";
   };
 
   # hocr-tools uses a test framework that requires internet access
diff --git a/pkgs/development/python-modules/humblewx/default.nix b/pkgs/development/python-modules/humblewx/default.nix
index e027d5569591..5f7fbf454c60 100644
--- a/pkgs/development/python-modules/humblewx/default.nix
+++ b/pkgs/development/python-modules/humblewx/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "thetimelineproj";
     repo = "humblewx";
     rev = version;
-    sha256 = "0fv8gwlbcj000qq34inbwgxf0xgibs590dsyqnw0mmyb7f1iq210";
+    hash = "sha256-IAgcgzvL1wq4xV43kIpe8XXg+uPLRjIwBgBItih/aDs=";
   };
 
   propagatedBuildInputs = [ wxpython ];
diff --git a/pkgs/development/python-modules/hydrawiser/default.nix b/pkgs/development/python-modules/hydrawiser/default.nix
index 6fcffffc1d86..5fe4ee598b36 100644
--- a/pkgs/development/python-modules/hydrawiser/default.nix
+++ b/pkgs/development/python-modules/hydrawiser/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "ptcryan";
     repo = "hydrawiser";
     rev = "v${version}";
-    sha256 = "161hazlpvd71xcl2ja86560wm5lnrjv210ki3ji37l6c6gwmhjdj";
+    hash = "sha256-sklY+TPM0DOiHHGCILbMlpbKgSkGKSko6+G0felXMJg=";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
index f8df56888a7b..bd82c22c8d6a 100644
--- a/pkgs/development/python-modules/imantics/default.nix
+++ b/pkgs/development/python-modules/imantics/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage {
     owner = "jsbroks";
     repo = "imantics";
     rev = "76d81036d8f92854d63ad9938dd76c718f8b482e";
-    sha256 = "1zv2gj8cbakhh2fyr2611cbqhfk37a56x973ny9n43y70n26pzm8";
+    hash = "sha256-qP5rhAXHD2KTt+Okboo6YzqIFwvBiOydgHCqxZB8Yv8=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/imaplib2/default.nix b/pkgs/development/python-modules/imaplib2/default.nix
index 7bbfc27796ac..a19819d499e0 100644
--- a/pkgs/development/python-modules/imaplib2/default.nix
+++ b/pkgs/development/python-modules/imaplib2/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "jazzband";
     repo = "imaplib2";
     rev = "v${version}";
-    sha256 = "14asi3xnvf4bb394k5j8c3by6svvmrr75pawzy6kaax5jx0h793m";
+    hash = "sha256-daQDQZelKzWN/1zdcnKue2vj12BIlknSWIu4bfuIWpE=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
index 7668497f2110..92f6870f2f11 100644
--- a/pkgs/development/python-modules/imgsize/default.nix
+++ b/pkgs/development/python-modules/imgsize/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "ojii";
     repo = "imgsize";
     tag = version;
-    sha256 = "sha256-pHLYDC3UjrCKOdfgo2OreE5hGyIyWVSIsQR6piJZe6k=";
+    hash = "sha256-pHLYDC3UjrCKOdfgo2OreE5hGyIyWVSIsQR6piJZe6k=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
diff --git a/pkgs/development/python-modules/interface-meta/default.nix b/pkgs/development/python-modules/interface-meta/default.nix
index 599a23fe244e..59efff01e71a 100644
--- a/pkgs/development/python-modules/interface-meta/default.nix
+++ b/pkgs/development/python-modules/interface-meta/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "matthewwardrop";
     repo = "interface_meta";
     rev = "v${version}";
-    sha256 = "0rzh11wnab33b11391vc2ynf8ncxn22b12wn46lmgkrc5mqza8hd";
+    hash = "sha256-DSL1cS0sz1epIZaLsISwnVnkrBdshzRCWGMsZXkI8Gc=";
   };
 
   patches = [ ./0001-fix-version.patch ];
diff --git a/pkgs/development/python-modules/itemdb/default.nix b/pkgs/development/python-modules/itemdb/default.nix
index af314bddd941..634400def467 100644
--- a/pkgs/development/python-modules/itemdb/default.nix
+++ b/pkgs/development/python-modules/itemdb/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "almarklein";
     repo = "itemdb";
     tag = "v${version}";
-    sha256 = "sha256-HXdOERq2td6CME8zWN0DRVkSlmdqTg2po7aJrOuITHE=";
+    hash = "sha256-HXdOERq2td6CME8zWN0DRVkSlmdqTg2po7aJrOuITHE=";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/itunespy/default.nix b/pkgs/development/python-modules/itunespy/default.nix
index 156cba6383cb..71aa63c60d6a 100644
--- a/pkgs/development/python-modules/itunespy/default.nix
+++ b/pkgs/development/python-modules/itunespy/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "sleepyfran";
     repo = "itunespy";
     tag = "v${version}";
-    sha256 = "sha256-QvSKJAZa8v0tGURXwo4Dwo73JqsYs1xsBHW0lcaM7bk=";
+    hash = "sha256-QvSKJAZa8v0tGURXwo4Dwo73JqsYs1xsBHW0lcaM7bk=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/itypes/default.nix b/pkgs/development/python-modules/itypes/default.nix
index f98f3b77b7e6..c58ce134a5f3 100644
--- a/pkgs/development/python-modules/itypes/default.nix
+++ b/pkgs/development/python-modules/itypes/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     repo = "itypes";
     owner = "tomchristie";
     rev = version;
-    sha256 = "1ljhjp9pacbrv2phs58vppz1dlxix01p98kfhyclvbml6dgjcr52";
+    hash = "sha256-omQmXzO0rk2Zh26idAPosdMW/r0bFQ2v2HkxddOVUNI=";
   };
 
   nativeCheckInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/jaraco-classes/default.nix b/pkgs/development/python-modules/jaraco-classes/default.nix
index 1e1eb826b7d7..f33b901a8efa 100644
--- a/pkgs/development/python-modules/jaraco-classes/default.nix
+++ b/pkgs/development/python-modules/jaraco-classes/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "jaraco";
     repo = "jaraco.classes";
     tag = "v${version}";
-    sha256 = "sha256-pXDsLKiEru+UXcEBT4/cP1u8s9vSn1Zhf7Qnwy9Zr0I=";
+    hash = "sha256-pXDsLKiEru+UXcEBT4/cP1u8s9vSn1Zhf7Qnwy9Zr0I=";
   };
 
   pythonNamespaces = [ "jaraco" ];
diff --git a/pkgs/development/python-modules/javaproperties/default.nix b/pkgs/development/python-modules/javaproperties/default.nix
index 5feb77b3d3c6..e9b0eb9714c9 100644
--- a/pkgs/development/python-modules/javaproperties/default.nix
+++ b/pkgs/development/python-modules/javaproperties/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "jwodder";
     repo = "javaproperties";
     tag = "v${version}";
-    sha256 = "sha256-8Deo6icInp7QpTqa+Ou6l36/23skxKOYRef2GbumDqo=";
+    hash = "sha256-8Deo6icInp7QpTqa+Ou6l36/23skxKOYRef2GbumDqo=";
   };
 
   build-system = [ hatchling ];
diff --git a/pkgs/development/python-modules/jieba/default.nix b/pkgs/development/python-modules/jieba/default.nix
index 0568ec71ead6..57d73128d75a 100644
--- a/pkgs/development/python-modules/jieba/default.nix
+++ b/pkgs/development/python-modules/jieba/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "fxsjy";
     repo = "jieba";
     rev = "v${version}";
-    sha256 = "028vmd6sj6wn9l1ilw7qfmlpyiysnlzdgdlhwxs6j4fvq0gyrwxk";
+    hash = "sha256-s/PsH8DbEWl055C21z612kd/aXX4cBoDTZYbqU2rGwk=";
   };
 
   # UnicodeEncodeError
diff --git a/pkgs/development/python-modules/jsondate/default.nix b/pkgs/development/python-modules/jsondate/default.nix
index 4ba91069df49..69cb22b9158a 100644
--- a/pkgs/development/python-modules/jsondate/default.nix
+++ b/pkgs/development/python-modules/jsondate/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "ilya-kolpakov";
     repo = "jsondate";
     tag = "v${version}";
-    sha256 = "0nhvi48nc0bmad5ncyn6c9yc338krs3xf10bvv55xgz25c5gdgwy";
+    hash = "sha256-nr/2Civiv17K3gsE14fOE43BfGLGemZLU3UBZhGJG1o=";
     fetchSubmodules = true; # Fetching by tag does not work otherwise
   };
 
diff --git a/pkgs/development/python-modules/jsonstreams/default.nix b/pkgs/development/python-modules/jsonstreams/default.nix
index 5227d722c3dc..325906001711 100644
--- a/pkgs/development/python-modules/jsonstreams/default.nix
+++ b/pkgs/development/python-modules/jsonstreams/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "dcbaker";
     repo = "jsonstreams";
     rev = version;
-    sha256 = "0qw74wz9ngz9wiv89vmilbifsbvgs457yn1bxnzhrh7g4vs2wcav";
+    hash = "sha256-WzEu9CbvwAy/7StYfwrRby/t4qKx7oR25Ok/mz4nh2M=";
   };
 
   propagatedBuildInputs = [ six ];
diff --git a/pkgs/development/python-modules/junit-xml/default.nix b/pkgs/development/python-modules/junit-xml/default.nix
index 5bc9d646e294..e46b265db666 100644
--- a/pkgs/development/python-modules/junit-xml/default.nix
+++ b/pkgs/development/python-modules/junit-xml/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage {
     repo = "python-junit-xml";
     # No tags...sigh
     rev = "856414648cbab3f64e69b856bc25cea8b9aa0377";
-    sha256 = "1sg03mv7dk3x4mjxjg127vqjmx0ms7v3a5aibxrclxlhmdqcgvb2";
+    hash = "sha256-Yu3HcKuQdspyX1EVNfbRFfQq8T4iPNllJX3MdnYd4Ok=";
   };
 
   propagatedBuildInputs = [ six ];
diff --git a/pkgs/development/python-modules/justbackoff/default.nix b/pkgs/development/python-modules/justbackoff/default.nix
index 309557519827..c2e13b0f92cd 100644
--- a/pkgs/development/python-modules/justbackoff/default.nix
+++ b/pkgs/development/python-modules/justbackoff/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "alexferl";
     repo = "justbackoff";
     rev = "v${version}";
-    sha256 = "097j6jxgl4b3z46x9y9z10643vnr9v831vhagrxzrq6nviil2z6l";
+    hash = "sha256-1HxBY9zW4Px7fgruMNBO2e5BDAg/+dQN+WMR+ro08iQ=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/kaldi-active-grammar/default.nix b/pkgs/development/python-modules/kaldi-active-grammar/default.nix
index 38c00df1b2db..7fc9682c9947 100644
--- a/pkgs/development/python-modules/kaldi-active-grammar/default.nix
+++ b/pkgs/development/python-modules/kaldi-active-grammar/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "daanzu";
     repo = "kaldi-active-grammar";
     tag = "v${version}";
-    sha256 = "sha256-VyVshIEVp/ep4Ih7Kj66GF02JEZ4nwgJOtgR2DarzdY=";
+    hash = "sha256-VyVshIEVp/ep4Ih7Kj66GF02JEZ4nwgJOtgR2DarzdY=";
   };
 
   env = {
diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
index a12d8c2923e3..bff6bef8b5c2 100644
--- a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
+++ b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
@@ -22,7 +22,7 @@ let
       repo = "openfst";
       # required by https://github.com/daanzu/kaldi-fork-active-grammar/blob/e9c7d0ffca401cf312779d25f2c05a34b41ff696/cmake/third_party/openfst.cmake#L7
       rev = "0bca6e76d24647427356dc242b0adbf3b5f1a8d9";
-      sha256 = "1802rr14a03zl1wa5a0x1fa412kcvbgprgkadfj5s6s3agnn11rx";
+      hash = "sha256-PYdg7VNDG12ka2q+fN/abIpAlAsdqKJ4oH8ARULOAqA=";
     };
     buildInputs = [ zlib ];
   });
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "daanzu";
     repo = "kaldi-fork-active-grammar";
     rev = version;
-    sha256 = "+kT2xJRwDj/ECv/v/J1FpsINWOK8XkP9ZvZ9moFRl70=";
+    hash = "sha256-+kT2xJRwDj/ECv/v/J1FpsINWOK8XkP9ZvZ9moFRl70=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/keepkey/default.nix b/pkgs/development/python-modules/keepkey/default.nix
index 9b63a34aa008..5817baf562af 100644
--- a/pkgs/development/python-modules/keepkey/default.nix
+++ b/pkgs/development/python-modules/keepkey/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "keepkey";
     repo = "python-keepkey";
     rev = "v${version}";
-    sha256 = "00hqppdj3s9y25x4ad59y8axq94dd4chhw9zixq32sdrd9v8z55a";
+    hash = "sha256-qpSPdmq5aTFwjz9xCBlpjSTcFfKpNEV6ET7pIdu9GAI=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
index a2829d8613ef..c03f3bf25239 100644
--- a/pkgs/development/python-modules/keyutils/default.nix
+++ b/pkgs/development/python-modules/keyutils/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "sassoftware";
     repo = "python-keyutils";
     rev = version;
-    sha256 = "0pfqfr5xqgsqkxzrmj8xl2glyl4nbq0irs0k6ik7iy3gd3mxf5g1";
+    hash = "sha256-4RXX62hv+HhmNBPoHAFellBPn6AdyZp/n1g/3Et22F0=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/kneed/default.nix b/pkgs/development/python-modules/kneed/default.nix
index cdfe3fe15bf2..ec762005aa7a 100644
--- a/pkgs/development/python-modules/kneed/default.nix
+++ b/pkgs/development/python-modules/kneed/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "arvkevi";
     repo = "kneed";
     tag = "v${version}";
-    sha256 = "sha256-A9d5igX9Eqr3rgx93VMee9yFEs6WfO0bb/eCEFCxUJg=";
+    hash = "sha256-A9d5igX9Eqr3rgx93VMee9yFEs6WfO0bb/eCEFCxUJg=";
   };
 
   build-system = [ hatchling ];
diff --git a/pkgs/development/python-modules/lightparam/default.nix b/pkgs/development/python-modules/lightparam/default.nix
index 5839aac487b8..e652d2b47b26 100644
--- a/pkgs/development/python-modules/lightparam/default.nix
+++ b/pkgs/development/python-modules/lightparam/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "portugueslab";
     repo = "lightparam";
     rev = "v${version}";
-    sha256 = "13hlkvjcyz2lhvlfqyavja64jccbidshhs39sl4fibrn9iq34s3i";
+    hash = "sha256-cWgycEw2r+gI1WloCHWLizFJjJJbeezohlR8z+SeFI4=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
index b91330156b9a..679bd765fe5e 100644
--- a/pkgs/development/python-modules/lineedit/default.nix
+++ b/pkgs/development/python-modules/lineedit/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "randy3k";
     repo = "lineedit";
     rev = "v${version}";
-    sha256 = "fq2NpjIQkIq1yzXEUxi6cz80kutVqcH6MqJXHtpTFsk=";
+    hash = "sha256-fq2NpjIQkIq1yzXEUxi6cz80kutVqcH6MqJXHtpTFsk=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/livereload/default.nix b/pkgs/development/python-modules/livereload/default.nix
index f1cc13b44e99..db7480cc518d 100644
--- a/pkgs/development/python-modules/livereload/default.nix
+++ b/pkgs/development/python-modules/livereload/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "lepture";
     repo = "python-livereload";
     tag = "v${version}";
-    sha256 = "sha256-WFpPCUjvyGT826EkIuqAB4jcJOEqoohJY9Xw/EJrk6c=";
+    hash = "sha256-WFpPCUjvyGT826EkIuqAB4jcJOEqoohJY9Xw/EJrk6c=";
   };
 
   buildInputs = [ django ];
diff --git a/pkgs/development/python-modules/logster/default.nix b/pkgs/development/python-modules/logster/default.nix
index 1d34e72baafa..2ec682f2067c 100644
--- a/pkgs/development/python-modules/logster/default.nix
+++ b/pkgs/development/python-modules/logster/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "etsy";
     repo = "logster";
     rev = version;
-    sha256 = "06ac5hydas24h2cn8l5i69v1z0min5hwh6a1lcm1b08xnvpsi85q";
+    hash = "sha256-uKCo77YdgRUqo0EZyGGxsYIfdjKxUGSZgERo1TwsTBk=";
   };
 
   propagatedBuildInputs = [ pygtail ];
diff --git a/pkgs/development/python-modules/lomond/default.nix b/pkgs/development/python-modules/lomond/default.nix
index f5be74561e70..2edebb7d7975 100644
--- a/pkgs/development/python-modules/lomond/default.nix
+++ b/pkgs/development/python-modules/lomond/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "wildfoundry";
     repo = "dataplicity-${pname}";
     rev = "b30dad3cc38d5ff210c5dd01f8c3c76aa6c616d1";
-    sha256 = "0lydq0imala08wxdyg2iwhqa6gcdrn24ah14h91h2zcxjhjk4gv8";
+    hash = "sha256-aD8yJZSdfQFDgiRARYTNjT2jMORRPN86R0BRVSPAzVM=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/maxcube-api/default.nix b/pkgs/development/python-modules/maxcube-api/default.nix
index 1c790a69b6f8..07fe03a4f79f 100644
--- a/pkgs/development/python-modules/maxcube-api/default.nix
+++ b/pkgs/development/python-modules/maxcube-api/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "hackercowboy";
     repo = "python-${pname}";
     rev = "V${version}";
-    sha256 = "10k61gfpnqljf3p3qxr97xq7j67a9cr4ivd9v72hdni0znrbx6ym";
+    hash = "sha256-1Zu+sv0g2gbF2antSDJL6hh5cD8pdzzucJJie90LZoI=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/mbddns/default.nix b/pkgs/development/python-modules/mbddns/default.nix
index 57d9f32630ba..8434bca0ae43 100644
--- a/pkgs/development/python-modules/mbddns/default.nix
+++ b/pkgs/development/python-modules/mbddns/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "thinkl33t";
     repo = "mb-ddns";
     rev = version;
-    sha256 = "13xzkprqk1v0zlzx4a0n9zzpnlb1g2h6pc62ms66fj72lsmjynj7";
+    hash = "sha256-R1ovq6biSGeMrsKwa6B4YVF7/08WKNI//WCHifOdv48=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
diff --git a/pkgs/development/python-modules/mergedeep/default.nix b/pkgs/development/python-modules/mergedeep/default.nix
index 6854d80dc3c9..27872428316d 100644
--- a/pkgs/development/python-modules/mergedeep/default.nix
+++ b/pkgs/development/python-modules/mergedeep/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "clarketm";
     repo = "mergedeep";
     rev = "v${version}";
-    sha256 = "1msvvdzk33sxzgyvs4fs8dlsrsi7fjj038z83s0yw5h8m8d78469";
+    hash = "sha256-yRB0GqoIFu6BHuijAaR0J+qsaUPaEb39+12PMX/bW9c=";
   };
 
   nativeCheckInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
index c84e30d0a98c..294d66326bff 100644
--- a/pkgs/development/python-modules/mkdocs-exclude/default.nix
+++ b/pkgs/development/python-modules/mkdocs-exclude/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage {
     owner = "apenwarr";
     repo = "mkdocs-exclude";
     rev = "fdd67d2685ff706de126e99daeaaaf3f6f7cf3ae";
-    sha256 = "1phhl79xf4xq8w2sb2w5zm4bahcr33gsbxkz7dl1dws4qhcbxrfd";
+    hash = "sha256-zeW+GMRE8xZoO3/2pd8YmUG1SP2Fi6UFR7gT19OhEN4=";
   };
 
   propagatedBuildInputs = [ mkdocs ];
diff --git a/pkgs/development/python-modules/mlrose/default.nix b/pkgs/development/python-modules/mlrose/default.nix
index 21431e8a373e..44d964abff5a 100644
--- a/pkgs/development/python-modules/mlrose/default.nix
+++ b/pkgs/development/python-modules/mlrose/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "gkhayes";
     repo = "mlrose";
     rev = "v${version}";
-    sha256 = "1dn43k3rcypj58ymcj849b37w66jz7fphw8842v6mlbij3x0rxfl";
+    hash = "sha256-1PUM+pBx0Wq2IAhxeN350hh+xkoESVY9KvJ6lsccxLY=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/mnist/default.nix b/pkgs/development/python-modules/mnist/default.nix
index ff90bccc086c..f1af950f136b 100644
--- a/pkgs/development/python-modules/mnist/default.nix
+++ b/pkgs/development/python-modules/mnist/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "datapythonista";
     repo = "mnist";
     rev = "${pname}-${version}";
-    sha256 = "17r37pbxiv5dw857bmg990x836gq6sgww069w3q5jjg9m3xdm7dh";
+    hash = "sha256-sJ3a+qjpSVnw4MkAzp82+JmBOkjp1XUK4q3s2Nc9I58=";
   };
 
   propagatedBuildInputs = [ numpy ];
diff --git a/pkgs/development/python-modules/mock-open/default.nix b/pkgs/development/python-modules/mock-open/default.nix
index a69afacb77e0..11904c8706e1 100644
--- a/pkgs/development/python-modules/mock-open/default.nix
+++ b/pkgs/development/python-modules/mock-open/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "nivbend";
     repo = "mock-open";
     rev = "v${version}";
-    sha256 = "0qlz4y8jqxsnmqg03yp9f87rmnjrvmxm5qvm6n1218gm9k5dixbm";
+    hash = "sha256-dfXYykz1oSCCNXXjUnvdWdqaD3Lp+gEerlZ3LJEnn2I=";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/mock-services/default.nix b/pkgs/development/python-modules/mock-services/default.nix
index 9e752ca75d9a..84d138e652bb 100644
--- a/pkgs/development/python-modules/mock-services/default.nix
+++ b/pkgs/development/python-modules/mock-services/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "peopledoc";
     repo = "mock-services";
     rev = version;
-    sha256 = "1rqyyfwngi1xsd9a81irjxacinkj1zf6nqfvfxhi55ky34x5phf9";
+    hash = "sha256-ycFbOhl+lhJhd9tha9wPctrIVJc5BqRS0z3EZ7nzHuc=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/morphys/default.nix b/pkgs/development/python-modules/morphys/default.nix
index d191eea20850..56dec3fe235e 100644
--- a/pkgs/development/python-modules/morphys/default.nix
+++ b/pkgs/development/python-modules/morphys/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage {
     owner = "mkalinski";
     repo = "morphys";
     rev = "0642a71126c32cd26b3a443a5cac27e4e1f7240f";
-    sha256 = "1da8s04m5wwih9cvkrks3ymb8v082lia47f274hxmfhi6ma3qc8b";
+    hash = "sha256-CzE8VDURutohOcIdoiIVCGy0qh965rlZgpHzUgnQSLU=";
   };
 
   pythonImportsCheck = [ "morphys" ];
diff --git a/pkgs/development/python-modules/mpldatacursor/default.nix b/pkgs/development/python-modules/mpldatacursor/default.nix
index ffeedb3b3a8f..aece578551e6 100644
--- a/pkgs/development/python-modules/mpldatacursor/default.nix
+++ b/pkgs/development/python-modules/mpldatacursor/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "joferkington";
     repo = "mpldatacursor";
     rev = "v${version}";
-    sha256 = "0i1lwl6x6hgjq4xwsc138i4v5895lmnpfqwpzpnj5mlck6fy6rda";
+    hash = "sha256-qmXjnZmM1iLt/Zdjd22lJaGySUQjMM07wfJB0w3lNEQ=";
   };
 
   propagatedBuildInputs = [ matplotlib ];
diff --git a/pkgs/development/python-modules/ms-cv/default.nix b/pkgs/development/python-modules/ms-cv/default.nix
index a77a245a2f01..60d92adf0abe 100644
--- a/pkgs/development/python-modules/ms-cv/default.nix
+++ b/pkgs/development/python-modules/ms-cv/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "OpenXbox";
     repo = "ms_cv";
     rev = "v${version}";
-    sha256 = "0pkna0kvmq1cp4rx3dnzxsvvlxxngryp77k42wkyw2phv19a2mjd";
+    hash = "sha256-TVahUtjwCu4nF2Sec31+tne6t+7fttEzuSzguidQdl4=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/names/default.nix b/pkgs/development/python-modules/names/default.nix
index 4b6467ddad18..09982e07bebb 100644
--- a/pkgs/development/python-modules/names/default.nix
+++ b/pkgs/development/python-modules/names/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "treyhunner";
     repo = "names";
     rev = version;
-    sha256 = "0jfn11bl05k3qkqw0f4vi2i2lhllxdrbb1732qiisdy9fbvv8611";
+    hash = "sha256-IRi093LJNx0jFuOEtXLrlEIqooibOMDxxGMWQFcI1kk=";
   };
 
   nativeCheckInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/ndg-httpsclient/default.nix b/pkgs/development/python-modules/ndg-httpsclient/default.nix
index d8bd04d81b0a..47d3fb0ae29b 100644
--- a/pkgs/development/python-modules/ndg-httpsclient/default.nix
+++ b/pkgs/development/python-modules/ndg-httpsclient/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "cedadev";
     repo = "ndg_httpsclient";
     rev = version;
-    sha256 = "0lhsgs4am4xyjssng5p0vkfwqncczj1dpa0vss4lrhzq86mnn5rz";
+    hash = "sha256-Pxdrq0H4w0yJ1huo24L8jFnM3dzglme1lr6Tqoh+GlI=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/netmap/default.nix b/pkgs/development/python-modules/netmap/default.nix
index eb4552621882..f0e3e2f94411 100644
--- a/pkgs/development/python-modules/netmap/default.nix
+++ b/pkgs/development/python-modules/netmap/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "home-assistant-libs";
     repo = "python-nmap";
     tag = finalAttrs.version;
-    sha256 = "1a44zz9zsxy48ahlpjjrddpyfi7cnfknicfcp35hi588qm430mag";
+    hash = "sha256-T1UwSMUIlQjLuMyxaKez7ETnb2tZykuhQsR3/dP/hKg=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
index 360a2c65024c..fa3a5839b827 100644
--- a/pkgs/development/python-modules/nix-kernel/default.nix
+++ b/pkgs/development/python-modules/nix-kernel/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage {
     owner = "GTrunSec";
     repo = "nix-kernel";
     rev = "dfa42d0812d508ded99f690ee1a83281d900a3ec";
-    sha256 = "1lf4rbbxjmq9h6g3wrdzx3v3dn1bndfmiybxiy0sjavgb6lzc8kq";
+    hash = "sha256-eCL2qVlvK6mBj335WF2zK9g29ui/ZT6egQlX2dfKxNE=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/nplusone/default.nix b/pkgs/development/python-modules/nplusone/default.nix
index 5cbb845e9e74..338ee147892a 100644
--- a/pkgs/development/python-modules/nplusone/default.nix
+++ b/pkgs/development/python-modules/nplusone/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "jmcarp";
     repo = "nplusone";
     rev = "v${version}";
-    sha256 = "0qdwpvvg7dzmksz3vqkvb27n52lq5sa8i06m7idnj5xk2dgjkdxg";
+    hash = "sha256-r7cpXxOzF2lbPNWAiJQumIpij1h74j2+nvW38/a+vGE=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/openrouteservice/default.nix b/pkgs/development/python-modules/openrouteservice/default.nix
index fd4ebb3b805b..a65c6c807244 100644
--- a/pkgs/development/python-modules/openrouteservice/default.nix
+++ b/pkgs/development/python-modules/openrouteservice/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "GIScience";
     repo = "${pname}-py";
     rev = "v${version}";
-    sha256 = "1d5qbygb81fhpwfdm1a118r3xv45xz9n9avfkgxkvw1n8y6ywz2q";
+    hash = "sha256-WHzujUc28D37m26rZNPvhew+MgpBhdocv9AFtJ5fuLQ=";
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/orvibo/default.nix b/pkgs/development/python-modules/orvibo/default.nix
index 4d67522b5523..18f80dbe8037 100644
--- a/pkgs/development/python-modules/orvibo/default.nix
+++ b/pkgs/development/python-modules/orvibo/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "happyleavesaoc";
     repo = "python-orvibo";
     rev = version;
-    sha256 = "sha256-Azmho47CEbRo18emmLKhYa/sViQX0oxUTUk4zdrpOaE=";
+    hash = "sha256-Azmho47CEbRo18emmLKhYa/sViQX0oxUTUk4zdrpOaE=";
   };
 
   # Project as no tests
diff --git a/pkgs/development/python-modules/pa-ringbuffer/default.nix b/pkgs/development/python-modules/pa-ringbuffer/default.nix
index 4ddd9af2b063..21cc5219c62b 100644
--- a/pkgs/development/python-modules/pa-ringbuffer/default.nix
+++ b/pkgs/development/python-modules/pa-ringbuffer/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "spatialaudio";
     repo = "python-pa-ringbuffer";
     rev = version;
-    sha256 = "1d4k6z13mc1f88m6wbhfx8hillb7q78n33ws5bmyblsdkv1gx607";
+    hash = "sha256-B5j+wp5N0+XrKpqPYdHBZ1EaIeoOLm4qQi6wOsI3k7Q=";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/path-and-address/default.nix b/pkgs/development/python-modules/path-and-address/default.nix
index 769003db0f8a..1b944ba15597 100644
--- a/pkgs/development/python-modules/path-and-address/default.nix
+++ b/pkgs/development/python-modules/path-and-address/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "joeyespo";
     repo = "path-and-address";
     rev = "v${version}";
-    sha256 = "0b0afpsaim06mv3lhbpm8fmawcraggc11jhzr6h72kdj1cqjk5h6";
+    hash = "sha256-BpYpMQuyTXGgyR/KENh7KjOuqkP1LkjHrgbUqPR1Ciw=";
   };
 
   nativeCheckInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/pdunehd/default.nix b/pkgs/development/python-modules/pdunehd/default.nix
index 84cd735b913a..74702171161c 100644
--- a/pkgs/development/python-modules/pdunehd/default.nix
+++ b/pkgs/development/python-modules/pdunehd/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "valentinalexeev";
     repo = "pdunehd";
     tag = version;
-    sha256 = "sha256-8CL7ZQ+tV0CKdqWWiPDbo6Q5d1iIj/vNbYshdjUpYSw=";
+    hash = "sha256-8CL7ZQ+tV0CKdqWWiPDbo6Q5d1iIj/vNbYshdjUpYSw=";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/permissionedforms/default.nix b/pkgs/development/python-modules/permissionedforms/default.nix
index abca6a5fd675..8b3dfb6cd9d1 100644
--- a/pkgs/development/python-modules/permissionedforms/default.nix
+++ b/pkgs/development/python-modules/permissionedforms/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     repo = "django-permissionedforms";
     owner = "wagtail";
     rev = "v${version}";
-    sha256 = "sha256-DQzPGmh5UEVpGWnW3IrEVPkZZ8mdiW9J851Ej4agTDc=";
+    hash = "sha256-DQzPGmh5UEVpGWnW3IrEVPkZZ8mdiW9J851Ej4agTDc=";
   };
 
   propagatedBuildInputs = [ django ];
diff --git a/pkgs/development/python-modules/piexif/default.nix b/pkgs/development/python-modules/piexif/default.nix
index 5ef21ec158a9..2b819d21e1da 100644
--- a/pkgs/development/python-modules/piexif/default.nix
+++ b/pkgs/development/python-modules/piexif/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "hMatoba";
     repo = "Piexif";
     rev = version;
-    sha256 = "1akmaxq1cjr8wghwaaql1bd3sajl8psshl58lprgfsigrvnklp8b";
+    hash = "sha256-C1067c4vavfypahQqPVFVCo92goUK8Xh4yhLFnBXdao=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
index 3a7878252aa3..50ce9e285d6f 100644
--- a/pkgs/development/python-modules/pijuice/default.nix
+++ b/pkgs/development/python-modules/pijuice/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     # Latest commit that fixes using the library against python 3.9 by renaming
     # isAlive() to is_alive(). The former function was removed in python 3.9.
     tag = "V${version}";
-    sha256 = "sha256-tPYuI+VzbxmTeY/L3s0oDoydRDXJ6t76KmLUyJzxUvU=";
+    hash = "sha256-tPYuI+VzbxmTeY/L3s0oDoydRDXJ6t76KmLUyJzxUvU=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pinboard/default.nix b/pkgs/development/python-modules/pinboard/default.nix
index 5284a79ff651..93bc097cd23c 100644
--- a/pkgs/development/python-modules/pinboard/default.nix
+++ b/pkgs/development/python-modules/pinboard/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "lionheart";
     repo = "pinboard.py";
     rev = version;
-    sha256 = "sha256-+JWr2QmdqASK/X10U0ZOZ95K2ctWceSW167raxZjIW4=";
+    hash = "sha256-+JWr2QmdqASK/X10U0ZOZ95K2ctWceSW167raxZjIW4=";
   };
 
   # tests require an API key
diff --git a/pkgs/development/python-modules/playsound/default.nix b/pkgs/development/python-modules/playsound/default.nix
index 97b0c1c462e6..c8ab2e0bb0b0 100644
--- a/pkgs/development/python-modules/playsound/default.nix
+++ b/pkgs/development/python-modules/playsound/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "TaylorSMarks";
     repo = "playsound";
     rev = "v${version}";
-    sha256 = "0jbq641lmb0apq4fy6r2zyag8rdqgrz8c4wvydzrzmxrp6yx6wyd";
+    hash = "sha256-zXPTvbm5159/85sThn5+uGX0lP8iG+8IvgqsSgMxeEk=";
   };
 
   doCheck = false;
diff --git a/pkgs/development/python-modules/plexauth/default.nix b/pkgs/development/python-modules/plexauth/default.nix
index 9831ba3b8140..02f95b734060 100644
--- a/pkgs/development/python-modules/plexauth/default.nix
+++ b/pkgs/development/python-modules/plexauth/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "jjlawren";
     repo = "python-plexauth";
     rev = "v${version}";
-    sha256 = "1wy6syz3cgfw28zvigh2br4jabg8rzpi5l0bhfb6vjjc7aam13ag";
+    hash = "sha256-T41QlTpMym2WgwvQEu/P6C0lSV4Cvrg/Etw9Nr7XxvM=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
index 421a16a06920..8c5bc3a9b99d 100644
--- a/pkgs/development/python-modules/plyer/default.nix
+++ b/pkgs/development/python-modules/plyer/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "kivy";
     repo = "plyer";
     tag = version;
-    sha256 = "sha256-7Icb2MVj5Uit86lRHxal6b7y9gIJ3UT2HNqpA9DYWVE=";
+    hash = "sha256-7Icb2MVj5Uit86lRHxal6b7y9gIJ3UT2HNqpA9DYWVE=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pmdsky-debug-py/default.nix b/pkgs/development/python-modules/pmdsky-debug-py/default.nix
index beb58bf495b6..783c9f8c4997 100644
--- a/pkgs/development/python-modules/pmdsky-debug-py/default.nix
+++ b/pkgs/development/python-modules/pmdsky-debug-py/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "SkyTemple";
     repo = "pmdsky-debug-py";
     tag = version;
-    sha256 = "sha256-klgtuNjxNQcW01VkKCR69ahpno2XYoQy7MfZSOZ5H9Q=";
+    hash = "sha256-klgtuNjxNQcW01VkKCR69ahpno2XYoQy7MfZSOZ5H9Q=";
   };
 
   prePatch = "cd src";
diff --git a/pkgs/development/python-modules/property-manager/default.nix b/pkgs/development/python-modules/property-manager/default.nix
index 94762bed5b6f..406b5d55ef60 100644
--- a/pkgs/development/python-modules/property-manager/default.nix
+++ b/pkgs/development/python-modules/property-manager/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "xolox";
     repo = "python-property-manager";
     rev = version;
-    sha256 = "1v7hjm7qxpgk92i477fjhpcnjgp072xgr8jrgmbrxfbsv4cvl486";
+    hash = "sha256-BhG6Gdl6uZ5XfVmi/Lo44D5p2YXSnUOiSPPdjk+V8Ow=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/prox-tv/default.nix b/pkgs/development/python-modules/prox-tv/default.nix
index 9021664ef10e..cb57eaa97031 100644
--- a/pkgs/development/python-modules/prox-tv/default.nix
+++ b/pkgs/development/python-modules/prox-tv/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage {
     owner = "albarji";
     repo = "proxTV";
     rev = "e621585d5aaa7983fbee68583f7deae995d3bafb";
-    sha256 = "0mlrjbb5rw78dgijkr3bspmsskk6jqs9y7xpsgs35i46dvb327q5";
+    hash = "sha256-BR8x1m6GxDL007cfnzSWZk6t69Vr5Cnja+jwXNaSmVY=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/psautohint/default.nix b/pkgs/development/python-modules/psautohint/default.nix
index 3a00ad840176..50c5c551cbf7 100644
--- a/pkgs/development/python-modules/psautohint/default.nix
+++ b/pkgs/development/python-modules/psautohint/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "adobe-type-tools";
     repo = "psautohint";
     tag = "v${finalAttrs.version}";
-    sha256 = "125nx7accvbk626qlfar90va1995kp9qfrz6a978q4kv2kk37xai";
+    hash = "sha256-UfUz5hR7EoxOUuZnh9OdJaWgNkhZOYqNMHNtxtTptog=";
     fetchSubmodules = true; # data dir for tests
   };
 
diff --git a/pkgs/development/python-modules/purepng/default.nix b/pkgs/development/python-modules/purepng/default.nix
index 39fd2e387239..b59c7ee53a82 100644
--- a/pkgs/development/python-modules/purepng/default.nix
+++ b/pkgs/development/python-modules/purepng/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage {
     owner = "Scondo";
     repo = "purepng";
     rev = "449aa00e97a8d7b8a200eb9048056d4da600a345";
-    sha256 = "105p7sxn2f21icfnqpah69mnd74r31szj330swbpz53k7gr6nlsv";
+    hash = "sha256-W1Nr8jtzlH8X12AM+XUYmZxmazJQXWwdi0E4Ybs+t4A=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pvextractor/default.nix b/pkgs/development/python-modules/pvextractor/default.nix
index 7f45f7b59876..7dd38332cfeb 100644
--- a/pkgs/development/python-modules/pvextractor/default.nix
+++ b/pkgs/development/python-modules/pvextractor/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "radio-astro-tools";
     repo = "pvextractor";
     tag = "v${version}";
-    sha256 = "sha256-TjwoTtoGWU6C6HdFuS+gJj69PUnfchPHs7UjFqwftVQ=";
+    hash = "sha256-TjwoTtoGWU6C6HdFuS+gJj69PUnfchPHs7UjFqwftVQ=";
   };
 
   buildInputs = [ pyqt-builder ];
diff --git a/pkgs/development/python-modules/py-expression-eval/default.nix b/pkgs/development/python-modules/py-expression-eval/default.nix
index 3cf32c836a13..372dca842227 100644
--- a/pkgs/development/python-modules/py-expression-eval/default.nix
+++ b/pkgs/development/python-modules/py-expression-eval/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "axiacore";
     repo = "py-expression-eval";
     rev = "v${version}";
-    sha256 = "YxhZd8V6ofphcNdcbBbrT5mc37O9c6W1mfhsvFVC+KM=";
+    hash = "sha256-YxhZd8V6ofphcNdcbBbrT5mc37O9c6W1mfhsvFVC+KM=";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/py-nightscout/default.nix b/pkgs/development/python-modules/py-nightscout/default.nix
index 2edb2ea7ac92..9de0447345fa 100644
--- a/pkgs/development/python-modules/py-nightscout/default.nix
+++ b/pkgs/development/python-modules/py-nightscout/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "marciogranzotto";
     repo = "py-nightscout";
     rev = "v${version}";
-    sha256 = "0kslmm3wrxhm307nqmjmq8i8vy1x6mjaqlgba0hgvisj6b4hx65k";
+    hash = "sha256-s5gOyTJSx/0gUOtRrGQ1PfiNIsJVVmwPGBX2zEetVE8=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/py-ubjson/default.nix b/pkgs/development/python-modules/py-ubjson/default.nix
index 5eb3ed52cdfc..3783ecd64337 100644
--- a/pkgs/development/python-modules/py-ubjson/default.nix
+++ b/pkgs/development/python-modules/py-ubjson/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "Iotic-Labs";
     repo = "py-ubjson";
     rev = "v${version}";
-    sha256 = "1frn97xfa88zrfmpnvdk1pc03yihlchhph99bhjayvzlfcrhm5v3";
+    hash = "sha256-Y5cKM3P0b68kXCnBCyGjMPoB2A2zbXuryx8h5fpJNrs=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/pyaehw4a1/default.nix b/pkgs/development/python-modules/pyaehw4a1/default.nix
index b10e845296c4..ab3bc3d50579 100644
--- a/pkgs/development/python-modules/pyaehw4a1/default.nix
+++ b/pkgs/development/python-modules/pyaehw4a1/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "bannhead";
     repo = "pyaehw4a1";
     rev = "v${version}";
-    sha256 = "0grs7kiyhzlwqzmw2yxkkglnwjfpimgwxbgp0047rlp3k8md7sjv";
+    hash = "sha256-W+rTKprj0nwIAPetzl+N10lu6Zuze8Hrx5x+6OM8Oj8=";
   };
 
   # no tests implemented
diff --git a/pkgs/development/python-modules/pyarlo/default.nix b/pkgs/development/python-modules/pyarlo/default.nix
index 7952d46aee34..67b8c6a9d320 100644
--- a/pkgs/development/python-modules/pyarlo/default.nix
+++ b/pkgs/development/python-modules/pyarlo/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalattrs: {
     owner = "tchellomello";
     repo = "python-arlo";
     tag = finalattrs.version;
-    sha256 = "0pp7y2llk4xnf6zh57j5xas0gw5zqm42qaqssd8p4qa3g5rds8k3";
+    hash = "sha256-YyLdcnlDYXJR0xorLEjFv/AHtOpFngK/cbaTSanw514=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/pycuda/compyte.nix b/pkgs/development/python-modules/pycuda/compyte.nix
index b25844738aca..630c2faca6d3 100644
--- a/pkgs/development/python-modules/pycuda/compyte.nix
+++ b/pkgs/development/python-modules/pycuda/compyte.nix
@@ -8,7 +8,7 @@ mkDerivation {
     owner = "inducer";
     repo = "compyte";
     rev = "ac1c71d46428c14aa1bd1c09d7da19cd0298d5cc";
-    sha256 = "1980h017qi52b7fqwm75m481xs2napgdd3fbrzkfc29k085cbign";
+    hash = "sha256-9sXFCgIzCebmz8uN1t5VVugeEKnlVI7dWaJEfAKAAKU=";
   };
 
   installPhase = ''
diff --git a/pkgs/development/python-modules/pydes/default.nix b/pkgs/development/python-modules/pydes/default.nix
index 4cfc1bb8da0e..3a54dd966140 100644
--- a/pkgs/development/python-modules/pydes/default.nix
+++ b/pkgs/development/python-modules/pydes/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage {
     owner = "twhiteman";
     repo = "pyDes";
     rev = "e988a5ffc9abb8010fc75dba54904d1c5dbe83db";
-    sha256 = "0sic8wbyk5azb4d4m6zbc96lfqcw8s2pzcv9nric5yqc751613ww";
+    hash = "sha256-nI9gQjkM+8Jitmmzf4VGnGFHTWLrm0oaWV+V6RdHLGo=";
   };
 
   checkPhase = ''
diff --git a/pkgs/development/python-modules/pyeverlights/default.nix b/pkgs/development/python-modules/pyeverlights/default.nix
index af1cf9797271..678dfa23c96a 100644
--- a/pkgs/development/python-modules/pyeverlights/default.nix
+++ b/pkgs/development/python-modules/pyeverlights/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "joncar";
     repo = "pyeverlights";
     rev = version;
-    sha256 = "16xpq933j8yydq78fnf4f7ivyw5a45ix4mfycpmm91aj549p6pm0";
+    hash = "sha256-oF5zEylShVTrZd5V0mMhqnC/43HEWYcObt4jOUbCt5s=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
diff --git a/pkgs/development/python-modules/pyevmasm/default.nix b/pkgs/development/python-modules/pyevmasm/default.nix
index 3a2f66cb59f9..4d45d7cc0969 100644
--- a/pkgs/development/python-modules/pyevmasm/default.nix
+++ b/pkgs/development/python-modules/pyevmasm/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "crytic";
     repo = "pyevmasm";
     rev = version;
-    sha256 = "134q0z0dqzxzr0jw5jr98kp90kx2dl0qw9smykwxdgq555q1l6qa";
+    hash = "sha256-ChsacCkFv9b59FUnjgFtok+Q7kQpy8IlyL9/3MAHmIw=";
   };
 
   propagatedBuildInputs = [ future ];
diff --git a/pkgs/development/python-modules/pyflexit/default.nix b/pkgs/development/python-modules/pyflexit/default.nix
index 0e9b25fded2f..6be2765e2da0 100644
--- a/pkgs/development/python-modules/pyflexit/default.nix
+++ b/pkgs/development/python-modules/pyflexit/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "Sabesto";
     repo = "pyflexit";
     rev = version;
-    sha256 = "1ajlqr3z6zj4fyslqzpwpfkvh8xjx94wsznzij0vx0q7jp43bqig";
+    hash = "sha256-L+I1yJUHg76BjN9+zUnqsiO4p7v8fky1d0R+80fGVKo=";
   };
 
   # Project has no tests
diff --git a/pkgs/development/python-modules/pyflic/default.nix b/pkgs/development/python-modules/pyflic/default.nix
index 2b7f43fa6879..10f745904cbd 100644
--- a/pkgs/development/python-modules/pyflic/default.nix
+++ b/pkgs/development/python-modules/pyflic/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "soldag";
     repo = "pyflic";
     rev = version;
-    sha256 = "sha256-K1trMBZfc1aHSNSddq0v//Gv8ySgT/ONQYgrKWzw2qs=";
+    hash = "sha256-K1trMBZfc1aHSNSddq0v//Gv8ySgT/ONQYgrKWzw2qs=";
   };
 
   # Project thas no tests
diff --git a/pkgs/development/python-modules/pyftgl/default.nix b/pkgs/development/python-modules/pyftgl/default.nix
index 701194acfe1a..910a341f8be5 100644
--- a/pkgs/development/python-modules/pyftgl/default.nix
+++ b/pkgs/development/python-modules/pyftgl/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "umlaeute";
     repo = "pyftgl";
     tag = version;
-    sha256 = "sha256-mbzXpIPMNe6wfwaAAw/Ri8xaW6Z6kuNUhFFyzsiW7Is=";
+    hash = "sha256-mbzXpIPMNe6wfwaAAw/Ri8xaW6Z6kuNUhFFyzsiW7Is=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/pygnmi/default.nix b/pkgs/development/python-modules/pygnmi/default.nix
index f3bee76cba28..ed8b0ce33b92 100644
--- a/pkgs/development/python-modules/pygnmi/default.nix
+++ b/pkgs/development/python-modules/pygnmi/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "akarneliuk";
     repo = "pygnmi";
     tag = "v${version}";
-    sha256 = "sha256-2QPUyPGTtXlO6A05mmb/jofRidXfKq0xvH7lv1f9OQk=";
+    hash = "sha256-2QPUyPGTtXlO6A05mmb/jofRidXfKq0xvH7lv1f9OQk=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pyldavis/default.nix b/pkgs/development/python-modules/pyldavis/default.nix
index 4a85519730fa..88599179d8f2 100644
--- a/pkgs/development/python-modules/pyldavis/default.nix
+++ b/pkgs/development/python-modules/pyldavis/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "bmabey";
     repo = "pyLDAvis";
     rev = version;
-    sha256 = "sha256-WIQytds3PeU85l6ix2UUIwypjpM5rMZvQxiHx9BY91Y=";
+    hash = "sha256-WIQytds3PeU85l6ix2UUIwypjpM5rMZvQxiHx9BY91Y=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
index de7a3fb6509e..1ff76ad2650f 100644
--- a/pkgs/development/python-modules/pylev/default.nix
+++ b/pkgs/development/python-modules/pylev/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "toastdriven";
     repo = "pylev";
     rev = "v${version}";
-    sha256 = "0fgxjdnvnvavnxmxxd0fl5jyr2f31g3a26bwyxcpy56mgpd095c1";
+    hash = "sha256-gZUE2n3VFH9Z93wZocYLw4nsZaEOtN5rt1ttu22T/Tk=";
   };
 
   checkPhase = ''
diff --git a/pkgs/development/python-modules/pylint-celery/default.nix b/pkgs/development/python-modules/pylint-celery/default.nix
index a111e8312592..c7a77688890b 100644
--- a/pkgs/development/python-modules/pylint-celery/default.nix
+++ b/pkgs/development/python-modules/pylint-celery/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "PyCQA";
     repo = "pylint-celery";
     rev = version;
-    sha256 = "05fhwraq12c2724pn4py1bjzy5rmsrb1x68zck73nlp5icba6yap";
+    hash = "sha256-V3mjFovlUjvOZB+ZHlbWNRf/5Qr+EnuJOIKJgFXm0BU=";
   };
 
   propagatedBuildInputs = [ pylint-plugin-utils ];
diff --git a/pkgs/development/python-modules/pyls-flake8/default.nix b/pkgs/development/python-modules/pyls-flake8/default.nix
index 15e74f049a82..1023d34625eb 100644
--- a/pkgs/development/python-modules/pyls-flake8/default.nix
+++ b/pkgs/development/python-modules/pyls-flake8/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "emanspeaks";
     repo = "pyls-flake8";
     rev = "v${version}";
-    sha256 = "14wkmwh8mqr826vdzxhvhdwrnx2akzmnbv3ar391qs4imwqfjx3l";
+    hash = "sha256-dHTpMK+RaBzSyGrsZeufSnSbeYMb9t+2ESjjiiCvk5M=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pyls-isort/default.nix b/pkgs/development/python-modules/pyls-isort/default.nix
index c68d188f47dd..2ee21ccd0e65 100644
--- a/pkgs/development/python-modules/pyls-isort/default.nix
+++ b/pkgs/development/python-modules/pyls-isort/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "paradoxxxzero";
     repo = "pyls-isort";
     tag = "v${version}";
-    sha256 = "0xba0aiyjfdi9swjzxk26l94dwlwvn17kkfjfscxl8gvspzsn057";
+    hash = "sha256-pwCr/9X7IdqZdtLNeYLdnPJGEjVi9i+5TrE56aMCanU=";
   };
 
   # no tests
diff --git a/pkgs/development/python-modules/pyls-spyder/default.nix b/pkgs/development/python-modules/pyls-spyder/default.nix
index bfb5dedd5df8..012515773e4e 100644
--- a/pkgs/development/python-modules/pyls-spyder/default.nix
+++ b/pkgs/development/python-modules/pyls-spyder/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "spyder-ide";
     repo = "pyls-spyder";
     rev = "v${version}";
-    sha256 = "11ajbsia60d4c9s6m6rbvaqp1d69fcdbq6a98lkzkkzv2b9pdhkk";
+    hash = "sha256-c8J20xL7z/knRUkZvBpzybRwsdorm2p0YqQBo6JeUoU=";
   };
 
   propagatedBuildInputs = [ python-lsp-server ];
diff --git a/pkgs/development/python-modules/pymata-express/default.nix b/pkgs/development/python-modules/pymata-express/default.nix
index abcc4aea01e8..460127cc5069 100644
--- a/pkgs/development/python-modules/pymata-express/default.nix
+++ b/pkgs/development/python-modules/pymata-express/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "MrYsLab";
     repo = "pymata-express";
     rev = version;
-    sha256 = "1mibyn84kjahrv3kn51yl5mhkyig4piv6wanggzjflh5nm96bhy8";
+    hash = "sha256-yMNlUrUFUif/e1Zxs+MlL/oJa6E+FDvHzlDJSZD1K9Y=";
   };
 
   propagatedBuildInputs = [ pyserial ];
diff --git a/pkgs/development/python-modules/pymeteireann/default.nix b/pkgs/development/python-modules/pymeteireann/default.nix
index a89b02674620..2447f7e1878e 100644
--- a/pkgs/development/python-modules/pymeteireann/default.nix
+++ b/pkgs/development/python-modules/pymeteireann/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "DylanGore";
     repo = "PyMetEireann";
     tag = version;
-    sha256 = "sha256-b59I2h9A3QoXEBUYhbR0vsGGpQpOvFrqhHZnVCS8fLo=";
+    hash = "sha256-b59I2h9A3QoXEBUYhbR0vsGGpQpOvFrqhHZnVCS8fLo=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
index 52c979fc5b4f..05d865c4f381 100644
--- a/pkgs/development/python-modules/pynut2/default.nix
+++ b/pkgs/development/python-modules/pynut2/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "mezz64";
     repo = "python-nut2";
     rev = version;
-    sha256 = "1lg7n1frndfgw73s0ssl1h7kc6zxm7fpiwlc6v6d60kxzaj1dphx";
+    hash = "sha256-Hd4WpPp9AtPMNozyeN2p/Rs2DwxUa6DH4c81m12w59E=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/pyphotonfile/default.nix b/pkgs/development/python-modules/pyphotonfile/default.nix
index 174616fa66ab..9b3f519d0892 100644
--- a/pkgs/development/python-modules/pyphotonfile/default.nix
+++ b/pkgs/development/python-modules/pyphotonfile/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage {
     owner = "cab404";
     repo = "pyphotonfile";
     rev = "b7ee92a0071007bb1d6a5984262651beec26543d";
-    sha256 = "sha256-iB5ky4fPX8ZnvXlDpggqS/345k2x/mPC4cIgb9M0f/c=";
+    hash = "sha256-iB5ky4fPX8ZnvXlDpggqS/345k2x/mPC4cIgb9M0f/c=";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
index 3a3c3377ad72..2d5f56f08bf9 100644
--- a/pkgs/development/python-modules/pypubsub/default.nix
+++ b/pkgs/development/python-modules/pypubsub/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage {
     owner = "schollii";
     repo = "pypubsub";
     rev = "v4.0.3";
-    sha256 = "02j74w28wzmdvxkk8i561ywjgizjifq3hgcl080yj0rvkd3wivlb";
+    hash = "sha256-i+7IR5s7A+kBApQ9OLCL8scnuQ+mRDRn361+jgQnRwo=";
   };
 
   nativeCheckInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/pyroma/default.nix b/pkgs/development/python-modules/pyroma/default.nix
index b4a5f7802f00..9f7cab9ed993 100644
--- a/pkgs/development/python-modules/pyroma/default.nix
+++ b/pkgs/development/python-modules/pyroma/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "regebro";
     repo = "pyroma";
     tag = version;
-    sha256 = "sha256-J5+/1jc/Dvh7aPV9FgG/uhxWG4DbQISgx+kX4Ayd1cU=";
+    hash = "sha256-J5+/1jc/Dvh7aPV9FgG/uhxWG4DbQISgx+kX4Ayd1cU=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
index 307bff567d3b..3e3fda3bde9c 100644
--- a/pkgs/development/python-modules/pysc2/default.nix
+++ b/pkgs/development/python-modules/pysc2/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "deepmind";
     repo = "pysc2";
     tag = "v${version}";
-    sha256 = "sha256-70Uqs30Dyq1u+e1CTR8mO/rzZangBvgY0ah2l7VJLhQ=";
+    hash = "sha256-70Uqs30Dyq1u+e1CTR8mO/rzZangBvgY0ah2l7VJLhQ=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pysensors/default.nix b/pkgs/development/python-modules/pysensors/default.nix
index 94cb0f65e423..d73385b52845 100644
--- a/pkgs/development/python-modules/pysensors/default.nix
+++ b/pkgs/development/python-modules/pysensors/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage {
     owner = "bastienleonard";
     repo = "pysensors";
     rev = "ef46fc8eb181ecb8ad09b3d80bc002d23d9e26b3";
-    sha256 = "1xvbxnkz55fk5fpr514263c7s7s9r8hgrw4ybfaj5a0mligmmrfm";
+    hash = "sha256-1eVaX6QVqCKVW57w/CDKSR992DCChJKvK9OV8qfta/c=";
   };
 
   buildInputs = [ lm_sensors ];
diff --git a/pkgs/development/python-modules/pyspf/default.nix b/pkgs/development/python-modules/pyspf/default.nix
index ffa80ec5d305..06e7f54eff83 100644
--- a/pkgs/development/python-modules/pyspf/default.nix
+++ b/pkgs/development/python-modules/pyspf/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "sdgathman";
     repo = "pyspf";
     rev = "pyspf-${version}";
-    sha256 = "0bmimlmwrq9glnjc4i6pwch30n3y5wyqmkjfyayxqxkfrixqwydi";
+    hash = "sha256-sXmOe8xudty98k7Oij0vflgwIOPXRMKkpS/hzCutsS4=";
   };
 
   propagatedBuildInputs = [ py3dns ];
diff --git a/pkgs/development/python-modules/pyspinel/default.nix b/pkgs/development/python-modules/pyspinel/default.nix
index 4bb44ce60c2c..950b6cf3f7e6 100644
--- a/pkgs/development/python-modules/pyspinel/default.nix
+++ b/pkgs/development/python-modules/pyspinel/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage {
     owner = "openthread";
     repo = "pyspinel";
     rev = "50d104e29eacd92d229f0b7179ec1067f5851c17";
-    sha256 = "0s2r00zb909cq3dd28i91qbl0nz8cga3g98z84gq5jqkjpiy8269";
+    hash = "sha256-yQjk45UTy4IfQR+lN9Rj6FtAFw4pItHawCyBtD4AWWg=";
   };
 
   propagatedBuildInputs = [ pyserial ];
diff --git a/pkgs/development/python-modules/pysrt/default.nix b/pkgs/development/python-modules/pysrt/default.nix
index b9ebc40d5b49..ba98d0f3a8d3 100644
--- a/pkgs/development/python-modules/pysrt/default.nix
+++ b/pkgs/development/python-modules/pysrt/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "byroot";
     repo = "pysrt";
     rev = "v${version}";
-    sha256 = "1f5hxyzlh5mdvvi52qapys9qcinffr6ghgivb6k4jxa92cbs3mfg";
+    hash = "sha256-z9WhFxNJdUmmWTs++Ex2zkaGk/ZXYVHi3q0WSL/vsLg=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pysvg-py3/default.nix b/pkgs/development/python-modules/pysvg-py3/default.nix
index 5e007defff32..17ed62a5d8c5 100644
--- a/pkgs/development/python-modules/pysvg-py3/default.nix
+++ b/pkgs/development/python-modules/pysvg-py3/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "alorence";
     repo = "pysvg-py3";
     rev = version;
-    sha256 = "1slync0knpcjgl4xpym8w4249iy6vmrwbarpnbjzn9xca8g1h2f0";
+    hash = "sha256-wAkYHlKsJ/vlsjerxXPdxsdEBOGo+tsJfZJdOwGznuo=";
   };
 
   checkPhase = ''
diff --git a/pkgs/development/python-modules/pytest-error-for-skips/default.nix b/pkgs/development/python-modules/pytest-error-for-skips/default.nix
index 9afce76eef76..4740e91e51f4 100644
--- a/pkgs/development/python-modules/pytest-error-for-skips/default.nix
+++ b/pkgs/development/python-modules/pytest-error-for-skips/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "jankatins";
     repo = "pytest-error-for-skips";
     rev = version;
-    sha256 = "04i4jd3bg4lgn2jfh0a0dzg3ml9b2bjv2ndia6b64w96r3r4p3qr";
+    hash = "sha256-GY9L8sgmcWKWUbFZseUSK9E63m9AAeiksI+St0aTJBI=";
   };
 
   buildInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
index 5aa8671bf2dd..cb863ec1232e 100644
--- a/pkgs/development/python-modules/pytest-factoryboy/default.nix
+++ b/pkgs/development/python-modules/pytest-factoryboy/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "pytest-dev";
     repo = "pytest-factoryboy";
     rev = version;
-    sha256 = "sha256-9dMsUujMCk89Ze4H9VJRS+ihjk0PAxKb8xqlw0+ROEI=";
+    hash = "sha256-9dMsUujMCk89Ze4H9VJRS+ihjk0PAxKb8xqlw0+ROEI=";
   };
 
   build-system = [ poetry-core ];
diff --git a/pkgs/development/python-modules/pytest-freezegun/default.nix b/pkgs/development/python-modules/pytest-freezegun/default.nix
index 802c68186dbe..69e48e106c3c 100644
--- a/pkgs/development/python-modules/pytest-freezegun/default.nix
+++ b/pkgs/development/python-modules/pytest-freezegun/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "ktosiek";
     repo = "pytest-freezegun";
     rev = version;
-    sha256 = "10c4pbh03b4s1q8cjd75lr0fvyf9id0zmdk29566qqsmaz28npas";
+    hash = "sha256-Wl2LxFdVY2xMSWK2+kGLyfntQKblNMkQDpqsAeC6hIE=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pytest-pytestrail/default.nix b/pkgs/development/python-modules/pytest-pytestrail/default.nix
index d6500a421a14..290e08ffe4eb 100644
--- a/pkgs/development/python-modules/pytest-pytestrail/default.nix
+++ b/pkgs/development/python-modules/pytest-pytestrail/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "tolstislon";
     repo = "pytest-pytestrail";
     rev = version;
-    sha256 = "sha256-y34aRxQ8mu6b6GBRMFVzn1shMVc7TumdjRS3daMEZJM=";
+    hash = "sha256-y34aRxQ8mu6b6GBRMFVzn1shMVc7TumdjRS3daMEZJM=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
diff --git a/pkgs/development/python-modules/pytest-tornasync/default.nix b/pkgs/development/python-modules/pytest-tornasync/default.nix
index 12d82c4ee36c..dccc93db27f3 100644
--- a/pkgs/development/python-modules/pytest-tornasync/default.nix
+++ b/pkgs/development/python-modules/pytest-tornasync/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage {
     # upstream does not keep git tags in sync with pypy releases
     # https://github.com/eukaryote/pytest-tornasync/issues/9
     rev = "c5f013f1f727f1ca1fcf8cc748bba7f4a2d79e56";
-    sha256 = "04cg1cfrr55dbi8nljkpcsc103i5c6p0nr46vjr0bnxgkxx03x36";
+    hash = "sha256-ZvQBep+v2wWy3IZkC65hJQ4QmGZ3SmpRXK2UnB0LjxE=";
   };
 
   buildInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/pytest-vcr/default.nix b/pkgs/development/python-modules/pytest-vcr/default.nix
index affdea662cf3..590c2a22bee7 100644
--- a/pkgs/development/python-modules/pytest-vcr/default.nix
+++ b/pkgs/development/python-modules/pytest-vcr/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "ktosiek";
     repo = "pytest-vcr";
     rev = version;
-    sha256 = "1i6fin91mklvbi8jzfiswvwf1m91f43smpj36a17xrzk4gisfs6i";
+    hash = "sha256-0Win4yPz536CMkPeqgdxIdXg+OY6ui9RXJvOGpKNzsQ=";
   };
 
   buildInputs = [ pytest ];
diff --git a/pkgs/development/python-modules/python-constraint/default.nix b/pkgs/development/python-modules/python-constraint/default.nix
index 3b28590268c1..8d077559b5ad 100644
--- a/pkgs/development/python-modules/python-constraint/default.nix
+++ b/pkgs/development/python-modules/python-constraint/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "python-constraint";
     repo = "python-constraint";
     tag = version;
-    sha256 = "sha256-VTecK82VSDoUOkPnuC+PnQYPjPBsaPeWCqm2st6Wwvg=";
+    hash = "sha256-VTecK82VSDoUOkPnuC+PnQYPjPBsaPeWCqm2st6Wwvg=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/python-doi/default.nix b/pkgs/development/python-modules/python-doi/default.nix
index 43a3e99154f6..3ad0a4dbdd72 100644
--- a/pkgs/development/python-modules/python-doi/default.nix
+++ b/pkgs/development/python-modules/python-doi/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "papis";
     repo = "python-doi";
     rev = "v${version}";
-    sha256 = "sha256-c5Wo/bJuHwAG7XOy4Re9joYw14jWZ6QaRB4Wsk8StL0=";
+    hash = "sha256-c5Wo/bJuHwAG7XOy4Re9joYw14jWZ6QaRB4Wsk8StL0=";
   };
 
   disabled = !isPy3k;
diff --git a/pkgs/development/python-modules/python-ev3dev2/default.nix b/pkgs/development/python-modules/python-ev3dev2/default.nix
index 1f952f6977a0..ee38ab65a17e 100644
--- a/pkgs/development/python-modules/python-ev3dev2/default.nix
+++ b/pkgs/development/python-modules/python-ev3dev2/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "ev3dev";
     repo = "ev3dev-lang-python";
     rev = version;
-    sha256 = "XxsiQs3k5xKb+3RewARbvBbxaztdvdq3w5ZMgTq+kRc=";
+    hash = "sha256-XxsiQs3k5xKb+3RewARbvBbxaztdvdq3w5ZMgTq+kRc=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/development/python-modules/python-i18n/default.nix b/pkgs/development/python-modules/python-i18n/default.nix
index 88235ef2ce97..a2f80aea2d34 100644
--- a/pkgs/development/python-modules/python-i18n/default.nix
+++ b/pkgs/development/python-modules/python-i18n/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "danhper";
     repo = "python-i18n";
     rev = "v${version}";
-    sha256 = "6FahoHZqaOWYGaT9RqLARCm2kLfUIlYuauB6+0eX7jA=";
+    hash = "sha256-6FahoHZqaOWYGaT9RqLARCm2kLfUIlYuauB6+0eX7jA=";
   };
 
   # Replace use of deprecated assertRaisesRegexp
diff --git a/pkgs/development/python-modules/python-twitch-client/default.nix b/pkgs/development/python-modules/python-twitch-client/default.nix
index c06b3eeb6385..bbbfed69a8d0 100644
--- a/pkgs/development/python-modules/python-twitch-client/default.nix
+++ b/pkgs/development/python-modules/python-twitch-client/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "tsifrer";
     repo = "python-twitch-client";
     tag = version;
-    sha256 = "sha256-gxBpltwExb9bg3HLkz/MNlP5Q3/x97RHxhbwNqqanIM=";
+    hash = "sha256-gxBpltwExb9bg3HLkz/MNlP5Q3/x97RHxhbwNqqanIM=";
   };
 
   nativeBuildInputs = [ setuptools ];
diff --git a/pkgs/development/python-modules/python-twitter/default.nix b/pkgs/development/python-modules/python-twitter/default.nix
index a974c45cae77..073f4b93809c 100644
--- a/pkgs/development/python-modules/python-twitter/default.nix
+++ b/pkgs/development/python-modules/python-twitter/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "bear";
     repo = "python-twitter";
     rev = "v${version}";
-    sha256 = "08ydmf6dcd416cvw6xq1wxsz6b9s21f2mf9fh3y4qz9swj6n9h8z";
+    hash = "sha256-H8FkjeQ6fUz8gC65KlwQOi3zdecBd8M3M4E01oyrzSM=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/python-xmp-toolkit/default.nix b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
index 05229ad3df4b..f72eb03c4758 100644
--- a/pkgs/development/python-modules/python-xmp-toolkit/default.nix
+++ b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage {
     owner = "python-xmp-toolkit";
     repo = "python-xmp-toolkit";
     rev = "5692bdf8dac3581a0d5fb3c5aeb29be0ab6a54fc";
-    sha256 = "16bylcm183ilzp7mrpdzw0pzp6csv9v5v247914qsv2abg0hgl5y";
+    hash = "sha256-vtAHwVtKbI1JSIeIXXbampn7L+C/3VzP/TQOFCqjfpk=";
   };
 
   buildInputs = [ exempi ];
diff --git a/pkgs/development/python-modules/pythonegardia/default.nix b/pkgs/development/python-modules/pythonegardia/default.nix
index e9377ac4dd28..9c3c568c895a 100644
--- a/pkgs/development/python-modules/pythonegardia/default.nix
+++ b/pkgs/development/python-modules/pythonegardia/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "jeroenterheerdt";
     repo = "python-egardia";
     tag = "v${version}";
-    sha256 = "sha256-lQ/7tH74MllwFe2kF5OcYSb4rQd+yJU1W6ztG4Z6Y0U=";
+    hash = "sha256-lQ/7tH74MllwFe2kF5OcYSb4rQd+yJU1W6ztG4Z6Y0U=";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
index c73115aa9ee9..cbf403df0d1e 100644
--- a/pkgs/development/python-modules/pytm/default.nix
+++ b/pkgs/development/python-modules/pytm/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "OWASP";
     repo = "pytm";
     tag = "v${version}";
-    sha256 = "sha256-MseV1ucDCzSM36zx04g9v5euDX0t74KqUSB4+brHzt8=";
+    hash = "sha256-MseV1ucDCzSM36zx04g9v5euDX0t74KqUSB4+brHzt8=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pytun/default.nix b/pkgs/development/python-modules/pytun/default.nix
index 2f9254188557..4887e33c56bc 100644
--- a/pkgs/development/python-modules/pytun/default.nix
+++ b/pkgs/development/python-modules/pytun/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     rev = "v${version}";
     owner = "montag451";
     repo = "pytun";
-    sha256 = "sha256-DZ7CoLi6LPhuc55HF9dtek+/N4A29ecnZn7bk7jweuI=";
+    hash = "sha256-DZ7CoLi6LPhuc55HF9dtek+/N4A29ecnZn7bk7jweuI=";
   };
 
   # Test directory contains examples, not tests.
diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
index a9f27a755189..ac6c0c2c0d19 100644
--- a/pkgs/development/python-modules/pyu2f/default.nix
+++ b/pkgs/development/python-modules/pyu2f/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "google";
     repo = "pyu2f";
     tag = version;
-    sha256 = "0mx7bn1p3n0fxyxa82wg3c719hby7vqkxv57fhf7zvhlg2zfnr0v";
+    hash = "sha256-G2TrvngU7n8cdKfsPvE+fsEUDhuPC6S67w7YcYNdp1c=";
   };
 
   propagatedBuildInputs = [ six ];
diff --git a/pkgs/development/python-modules/pyuseragents/default.nix b/pkgs/development/python-modules/pyuseragents/default.nix
index 3ae0981f7ec7..02c6cb73545f 100644
--- a/pkgs/development/python-modules/pyuseragents/default.nix
+++ b/pkgs/development/python-modules/pyuseragents/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "Animenosekai";
     repo = "useragents";
     rev = "v${version}";
-    sha256 = "D7Qs3vsfkRH2FDkbfakrR+FfWzQFiOCQM7q9AdJavyU=";
+    hash = "sha256-D7Qs3vsfkRH2FDkbfakrR+FfWzQFiOCQM7q9AdJavyU=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/pyuv/default.nix b/pkgs/development/python-modules/pyuv/default.nix
index 3a2c05f39e3c..42df43b282ff 100644
--- a/pkgs/development/python-modules/pyuv/default.nix
+++ b/pkgs/development/python-modules/pyuv/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "saghul";
     repo = "pyuv";
     rev = "pyuv-${version}";
-    sha256 = "1wiwwdylz66lfsjh6p4iv7pfhzvnhwjk332625njizfhz3gq9fwr";
+    hash = "sha256-mbuE3/jQ/ShtEUaMMSWHdn/o7tmRXAOldtSYT33jPPI=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pyversasense/default.nix b/pkgs/development/python-modules/pyversasense/default.nix
index 98e2c8d74f40..8ad304c2205c 100644
--- a/pkgs/development/python-modules/pyversasense/default.nix
+++ b/pkgs/development/python-modules/pyversasense/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "imstevenxyz";
     repo = "pyversasense";
     rev = "v${version}";
-    sha256 = "vTaDEwImWDMInwti0Jj+j+RFEtXOOKtiH5wOMD6ZmJk=";
+    hash = "sha256-vTaDEwImWDMInwti0Jj+j+RFEtXOOKtiH5wOMD6ZmJk=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
diff --git a/pkgs/development/python-modules/pyvolumio/default.nix b/pkgs/development/python-modules/pyvolumio/default.nix
index 588891523fec..2b8bc00688bb 100644
--- a/pkgs/development/python-modules/pyvolumio/default.nix
+++ b/pkgs/development/python-modules/pyvolumio/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "OnFreund";
     repo = "PyVolumio";
     rev = "v${version}";
-    sha256 = "1nyvflap39cwq1cm9wwl9idvfmz1ixsl80f1dnskx22fk0lmvj4h";
+    hash = "sha256-kMhdKZhOiD61bcEBRHWP4Ve3W0yU81RZwJylcRV129s=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
index e003b022bb6e..3c3a87d920e0 100644
--- a/pkgs/development/python-modules/pyzbar/default.nix
+++ b/pkgs/development/python-modules/pyzbar/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "NaturalHistoryMuseum";
     repo = "pyzbar";
     tag = "v${version}";
-    sha256 = "8IZQY6qB4r1SUPItDlTDnVQuPs0I38K3yJ6LiPJuwbU=";
+    hash = "sha256-8IZQY6qB4r1SUPItDlTDnVQuPs0I38K3yJ6LiPJuwbU=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
index 96cf473a2b92..2792025fc9e9 100644
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ b/pkgs/development/python-modules/qreactor/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage {
     owner = "frmdstryr";
     repo = "qt-reactor";
     rev = "364b3f561fb0d4d3938404d869baa4db7a982bf0";
-    sha256 = "1nb5iwg0nfz86shw28a2kj5pyhd4jvvxhf73fhnfbl8scgnvjv9h";
+    hash = "sha256-MG257WMa0eUsdOM42PeWpEF/i5xCIcGhNug7Cx6PZdk=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/radiotherm/default.nix b/pkgs/development/python-modules/radiotherm/default.nix
index 287632ec913f..807c8a807bd6 100644
--- a/pkgs/development/python-modules/radiotherm/default.nix
+++ b/pkgs/development/python-modules/radiotherm/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "mhrivnak";
     repo = "radiotherm";
     rev = version;
-    sha256 = "0p37pc7l2malmjfkdlh4q2cfa6dqpsk1rah2j2xil0pj57ai6bks";
+    hash = "sha256-ei4T1SnyAhq7kAKqHKa+uBnlmMAE0jadrFRVQQ+7Z1w=";
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/range-typed-integers/default.nix b/pkgs/development/python-modules/range-typed-integers/default.nix
index 7e65bcf9b2bc..282e943ef41b 100644
--- a/pkgs/development/python-modules/range-typed-integers/default.nix
+++ b/pkgs/development/python-modules/range-typed-integers/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "theCapypara";
     repo = "range-typed-integers";
     rev = version;
-    sha256 = "sha256-4+XdalHq6Q2cBbuYi4x7kmCNQh1MwYf+XlLP9FzzzgE=";
+    hash = "sha256-4+XdalHq6Q2cBbuYi4x7kmCNQh1MwYf+XlLP9FzzzgE=";
   };
 
   pyproject = true;
diff --git a/pkgs/development/python-modules/ratelimit/default.nix b/pkgs/development/python-modules/ratelimit/default.nix
index 4b2049578d13..c74d1f1b3e98 100644
--- a/pkgs/development/python-modules/ratelimit/default.nix
+++ b/pkgs/development/python-modules/ratelimit/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "tomasbasham";
     repo = "ratelimit";
     rev = "v${version}";
-    sha256 = "04hy3hhh5xdqcsz0lx8j18zbj88kh5ik4wyi5d3a5sfy2hx70in2";
+    hash = "sha256-wkZwOhTe6aJGK9FzMmOBEyG5PgoSdQq+Zrj1AiEcHhI=";
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/raven/default.nix b/pkgs/development/python-modules/raven/default.nix
index c60859c4ca77..85d83139dd7e 100644
--- a/pkgs/development/python-modules/raven/default.nix
+++ b/pkgs/development/python-modules/raven/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "getsentry";
     repo = "raven-python";
     rev = version;
-    sha256 = "16x9ldl8cy7flw5kh7qmgbmflqyf210j3q6ac2lw61sgwajsnvw8";
+    hash = "sha256-iG+rpeJPB8OpYMrgIUEQzmPq6noVHzgLp+54hmijqZs=";
   };
 
   # requires outdated dependencies which have no official support for python 3.4
diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
index 093dbfe508f8..d9b18b1ba6c7 100644
--- a/pkgs/development/python-modules/readlike/default.nix
+++ b/pkgs/development/python-modules/readlike/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "jangler";
     repo = "readlike";
     rev = version;
-    sha256 = "1mw8j8ads8hqdbz42siwpffi4wi5s33z9g14a5c2i7vxp8m68qc1";
+    hash = "sha256-gWFkKrp9nyhYUSS89MfQJXISnbs8akH+ahgi3RSSiNc=";
   };
 
   nativeCheckInputs = [ unittestCheckHook ];
diff --git a/pkgs/development/python-modules/recline/default.nix b/pkgs/development/python-modules/recline/default.nix
index 767806f0bdbf..4d8e3a29fb0d 100644
--- a/pkgs/development/python-modules/recline/default.nix
+++ b/pkgs/development/python-modules/recline/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "NetApp";
     repo = "recline";
     tag = "v${version}";
-    sha256 = "sha256-xEH6fEq84nD3X6bPj1Yw36mjwHKlFKsVaMh4Iogzl18=";
+    hash = "sha256-xEH6fEq84nD3X6bPj1Yw36mjwHKlFKsVaMh4Iogzl18=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/recommonmark/default.nix b/pkgs/development/python-modules/recommonmark/default.nix
index 493460381d30..ba0fef924fcd 100644
--- a/pkgs/development/python-modules/recommonmark/default.nix
+++ b/pkgs/development/python-modules/recommonmark/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "rtfd";
     repo = "recommonmark";
     rev = version;
-    sha256 = "0kwm4smxbgq0c0ybkxfvlgrfb3gq9amdw94141jyykk9mmz38379";
+    hash = "sha256-6Qw0fq1pTu9lIIEk3qpK+I3l8qPb9bk8YAC/1asmlU8=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/reparser/default.nix b/pkgs/development/python-modules/reparser/default.nix
index b1749ded00e6..71b7df10d62a 100644
--- a/pkgs/development/python-modules/reparser/default.nix
+++ b/pkgs/development/python-modules/reparser/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "xmikos";
     repo = "reparser";
     rev = "v${version}";
-    sha256 = "04v7h52wny0j2qj37501nk33j0s4amm134kagdicx2is49zylzq1";
+    hash = "sha256-AX/qfyI6is5ie2qSEWpVRAM5xrQBlDMkFhJ4y0WBZxM=";
   };
 
   # no tests implemented
diff --git a/pkgs/development/python-modules/roku/default.nix b/pkgs/development/python-modules/roku/default.nix
index cd560fd2cca9..c8be8c74ae0e 100644
--- a/pkgs/development/python-modules/roku/default.nix
+++ b/pkgs/development/python-modules/roku/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "jcarbaugh";
     repo = "python-roku";
     rev = "v${version}";
-    sha256 = "09mq59kjll7gj1srw4qc921ncsm7cld95sbz5v3p2bwmgckpqza7";
+    hash = "sha256-R318J3uVL3HHLn/pkhplp2pmg0gME551kO9QKmcquCY=";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/rxv/default.nix b/pkgs/development/python-modules/rxv/default.nix
index da84c5561716..6409cca52710 100644
--- a/pkgs/development/python-modules/rxv/default.nix
+++ b/pkgs/development/python-modules/rxv/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "wuub";
     repo = "rxv";
     rev = "v${version}";
-    sha256 = "0jldnlzbfg5jm1nbgv91mlvcqkswd9f2n3qj9aqlbmj1cxq19yz8";
+    hash = "sha256-6PsUcGdB1kWxShIPK1xqXE/MNq0h7bdsqLI8tz61jUo=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
index d9e8c72bde07..211b75ada791 100644
--- a/pkgs/development/python-modules/sacremoses/default.nix
+++ b/pkgs/development/python-modules/sacremoses/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "hplt-project";
     repo = "sacremoses";
     tag = finalAttrs.version;
-    sha256 = "sha256-ked6/8oaGJwVW1jvpjrWtJYfr0GKUHdJyaEuzid/S3M=";
+    hash = "sha256-ked6/8oaGJwVW1jvpjrWtJYfr0GKUHdJyaEuzid/S3M=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/scienceplots/default.nix b/pkgs/development/python-modules/scienceplots/default.nix
index c647f6184067..03531a0b0579 100644
--- a/pkgs/development/python-modules/scienceplots/default.nix
+++ b/pkgs/development/python-modules/scienceplots/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "garrettj403";
     repo = "SciencePlots";
     rev = version;
-    sha256 = "sha256-Sj0SdTu0M0wgTiUuC9ad73W8olsnbjzJgkaIsYKPYvo=";
+    hash = "sha256-Sj0SdTu0M0wgTiUuC9ad73W8olsnbjzJgkaIsYKPYvo=";
   };
 
   build-system = [ setuptools-scm ];
diff --git a/pkgs/development/python-modules/scikit-learn-extra/default.nix b/pkgs/development/python-modules/scikit-learn-extra/default.nix
index 3f5f9b990265..8f23b4d4d89a 100644
--- a/pkgs/development/python-modules/scikit-learn-extra/default.nix
+++ b/pkgs/development/python-modules/scikit-learn-extra/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "scikit-learn-contrib";
     repo = "scikit-learn-extra";
     tag = "v${version}";
-    sha256 = "sha256-dHOwo6NIuhcvIehpuJQ621JEg5O3mnXycAhpTZKaxns=";
+    hash = "sha256-dHOwo6NIuhcvIehpuJQ621JEg5O3mnXycAhpTZKaxns=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/scikit-tda/default.nix b/pkgs/development/python-modules/scikit-tda/default.nix
index f6a2cc54fcbf..a3b4788e59a0 100644
--- a/pkgs/development/python-modules/scikit-tda/default.nix
+++ b/pkgs/development/python-modules/scikit-tda/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "scikit-tda";
     repo = "scikit-tda";
     tag = "v${version}";
-    sha256 = "sha256-sf7UxCFJZlIMGOgNFwoh/30U7xsBCZuJ3eumsjEelMc=";
+    hash = "sha256-sf7UxCFJZlIMGOgNFwoh/30U7xsBCZuJ3eumsjEelMc=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/segments/default.nix b/pkgs/development/python-modules/segments/default.nix
index 60e3c961d0db..665266cbf13e 100644
--- a/pkgs/development/python-modules/segments/default.nix
+++ b/pkgs/development/python-modules/segments/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "cldf";
     repo = "segments";
     rev = "v${version}";
-    sha256 = "sha256-XhJH87Bb9wGNPpPymRjgPYLv2zr4hGAyIAbTMk0uCU0=";
+    hash = "sha256-XhJH87Bb9wGNPpPymRjgPYLv2zr4hGAyIAbTMk0uCU0=";
   };
 
   nativeBuildInputs = [ setuptools ];
diff --git a/pkgs/development/python-modules/seqeval/default.nix b/pkgs/development/python-modules/seqeval/default.nix
index d473a7400f15..fcaf0dd2d9b2 100644
--- a/pkgs/development/python-modules/seqeval/default.nix
+++ b/pkgs/development/python-modules/seqeval/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "chakki-works";
     repo = "seqeval";
     rev = "v${version}";
-    sha256 = "0qv05gn54kc4wpmwnflmfqw4gwwb8lxqhkiihl0pvl7s2i7qzx2j";
+    hash = "sha256-UvSPTxT60H0BhTFOiDtFi/NHOHaVOsvr5YRNUuwrYGM=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/simple-websocket-server/default.nix b/pkgs/development/python-modules/simple-websocket-server/default.nix
index 968f95774f11..42da0d7995ec 100644
--- a/pkgs/development/python-modules/simple-websocket-server/default.nix
+++ b/pkgs/development/python-modules/simple-websocket-server/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage {
     owner = "dpallot";
     repo = "simple-websocket-server";
     rev = "34e6def93502943d426fb8bb01c6901341dd4fe6";
-    sha256 = "19rcpdx4vxg9is1cpyh9m9br5clyzrpb7gyfqsl0g3im04m098n5";
+    hash = "sha256-xaIEKgE1jgeoxs6/s27+nrKSV6oJ+suCjun1TXq7LKc=";
   };
 
   doCheck = false; # no tests
diff --git a/pkgs/development/python-modules/simpleaudio/default.nix b/pkgs/development/python-modules/simpleaudio/default.nix
index d0aa31dadddd..d1d82b658fcd 100644
--- a/pkgs/development/python-modules/simpleaudio/default.nix
+++ b/pkgs/development/python-modules/simpleaudio/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "hamiltron";
     repo = "py-simple-audio";
     rev = version;
-    sha256 = "12nypzb1m14yip4zrbzin5jc5awyp1d5md5y40g5anj4phb4hx1i";
+    hash = "sha256-MXRIFrxEWlUeIL60Wlq4nqvCZLHxr/zJjZ6EGta/3oo=";
   };
 
   patches = [ ./python312-fix.patch ];
diff --git a/pkgs/development/python-modules/simplebayes/default.nix b/pkgs/development/python-modules/simplebayes/default.nix
index cdb3f6998f67..1f9ba016483a 100644
--- a/pkgs/development/python-modules/simplebayes/default.nix
+++ b/pkgs/development/python-modules/simplebayes/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage {
     owner = "hickeroar";
     # NOTE: This is actually 1.5.8 but the tag is wrong!
     rev = "1.5.7";
-    sha256 = "0mp7rvfdmpfxnka4czw3lv5kkh6gdxh6dm4r6hcln1zzfg9lxp4h";
+    hash = "sha256-kNxO03P/B0sZNJnUZmBvz8A5y6aDf0bUtN3d2tzO51Y=";
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/simplehound/default.nix b/pkgs/development/python-modules/simplehound/default.nix
index 0798be6ebd55..a1d32abfde39 100644
--- a/pkgs/development/python-modules/simplehound/default.nix
+++ b/pkgs/development/python-modules/simplehound/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "robmarkcole";
     repo = "simplehound";
     rev = "v${version}";
-    sha256 = "1b5m3xjmk0l6ynf0yvarplsfsslgklalfcib7sikxg3v5hiv9qwh";
+    hash = "sha256-kOO0Iyx7vD6jPisyRxWdj2rtNL1ZbQ+c9YaCWWUftaw=";
   };
 
   propagatedBuildInputs = [ requests ];
diff --git a/pkgs/development/python-modules/simplenote/default.nix b/pkgs/development/python-modules/simplenote/default.nix
index b9a725812e8c..b04cecd083fd 100644
--- a/pkgs/development/python-modules/simplenote/default.nix
+++ b/pkgs/development/python-modules/simplenote/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "simplenote-vim";
     repo = "simplenote.py";
     rev = "v${version}";
-    sha256 = "1grvvgzdybhxjydalnsgh2aaz3f48idv5lqs48gr0cn7n18xwhd5";
+    hash = "sha256-pUHeUbDHMpAfIhrTsltExI2vlIBPW6qalx0u3/7bO78=";
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
index bc4a528b6297..9d59dbdab113 100644
--- a/pkgs/development/python-modules/skidl/default.nix
+++ b/pkgs/development/python-modules/skidl/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "devbisme";
     repo = "skidl";
     tag = "v${version}";
-    sha256 = "sha256-7rauFhaLXyZ5SGtEF7qoAbrj/VgP4qpl+BWUeERefb4=";
+    hash = "sha256-7rauFhaLXyZ5SGtEF7qoAbrj/VgP4qpl+BWUeERefb4=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/skytemple-icons/default.nix b/pkgs/development/python-modules/skytemple-icons/default.nix
index c72ac6f693f2..e514b3d7c1b1 100644
--- a/pkgs/development/python-modules/skytemple-icons/default.nix
+++ b/pkgs/development/python-modules/skytemple-icons/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "SkyTemple";
     repo = "skytemple-icons";
     rev = version;
-    sha256 = "0wagdvzks9irdl5lj8sfqkkvfwwmdpvjyzx6424shvpp5mk28dcv";
+    hash = "sha256-mzUkZi33bqiJIKZ/L/dtlXO358ROI0kLbTkmPf9uT3E=";
   };
 
   doCheck = false; # there are no tests
diff --git a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix b/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
index 6d091e943821..665623f45df2 100644
--- a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
+++ b/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "bendews";
     repo = "somfy-mylink-synergy";
     rev = "v${version}";
-    sha256 = "1aa178b5lxdzfa4z7sjw6ky39dkfazp7dqs9dq78z2zay2sqgmgr";
+    hash = "sha256-+dWHtfDqi48Obknjdu5XbrY0/DRc6vOJcr91WhY6Qak=";
   };
 
   # no tests implemented
diff --git a/pkgs/development/python-modules/sparklines/default.nix b/pkgs/development/python-modules/sparklines/default.nix
index 0b41f563fdb4..040e90d5de0b 100644
--- a/pkgs/development/python-modules/sparklines/default.nix
+++ b/pkgs/development/python-modules/sparklines/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "deeplook";
     repo = "sparklines";
     tag = "v${version}";
-    sha256 = "sha256-jiMrxZMWN+moap0bDH+uy66gF4XdGst9HJpnboJrQm4=";
+    hash = "sha256-jiMrxZMWN+moap0bDH+uy66gF4XdGst9HJpnboJrQm4=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/sphinx-better-theme/default.nix b/pkgs/development/python-modules/sphinx-better-theme/default.nix
index 579cd77df537..bc1ea1426369 100644
--- a/pkgs/development/python-modules/sphinx-better-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-better-theme/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "irskep";
     repo = "sphinx-better-theme";
     tag = "v${version}";
-    sha256 = "sha256-eFA1U2jMeOH7xabonYg/bV6eTAFBew6+WaK2uKWlsUc=";
+    hash = "sha256-eFA1U2jMeOH7xabonYg/bV6eTAFBew6+WaK2uKWlsUc=";
   };
 
   nativeBuildInputs = [ sphinxHook ];
diff --git a/pkgs/development/python-modules/sphinx-markdown-parser/default.nix b/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
index 5dea014a1c77..a4d84e0c4202 100644
--- a/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
+++ b/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage {
     # Upstream maintainer currently does not tag releases
     # https://github.com/clayrisser/sphinx-markdown-parser/issues/35
     rev = "2fd54373770882d1fb544dc6524c581c82eedc9e";
-    sha256 = "0i0hhapmdmh83yx61lxi2h4bsmhnzddamz95844g2ghm132kw5mv";
+    hash = "sha256-uxY+xQgVPvEIQSX9qlr7Fla9CBSx02C6HwjWVq+CEEQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
diff --git a/pkgs/development/python-modules/stups-cli-support/default.nix b/pkgs/development/python-modules/stups-cli-support/default.nix
index d3b35577a85f..eee53852e2f3 100644
--- a/pkgs/development/python-modules/stups-cli-support/default.nix
+++ b/pkgs/development/python-modules/stups-cli-support/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "zalando-stups";
     repo = "stups-cli-support";
     rev = version;
-    sha256 = "sha256-/UsQzV1Ljd+K8AIj55UmiVXAshX+rUbYxFeSK7YGgn8=";
+    hash = "sha256-/UsQzV1Ljd+K8AIj55UmiVXAshX+rUbYxFeSK7YGgn8=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/stups-fullstop/default.nix b/pkgs/development/python-modules/stups-fullstop/default.nix
index 91f20f06c5b7..bf121446f7a8 100644
--- a/pkgs/development/python-modules/stups-fullstop/default.nix
+++ b/pkgs/development/python-modules/stups-fullstop/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "zalando-stups";
     repo = "fullstop-cli";
     rev = version;
-    sha256 = "1cpzz1b8g2mich7c1p74vfgw70vlxpgwi82a1ld82wv3srwqa0h3";
+    hash = "sha256-AwKFedZjc4EaDUqgyN/tdIPDn9vk3MAOZLGKh1b4/7I=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/stups-tokens/default.nix b/pkgs/development/python-modules/stups-tokens/default.nix
index 8a0f9cebad98..f2d2c020c927 100644
--- a/pkgs/development/python-modules/stups-tokens/default.nix
+++ b/pkgs/development/python-modules/stups-tokens/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "zalando-stups";
     repo = "python-tokens";
     rev = version;
-    sha256 = "09z3l3xzdlwpivbi141gk1k0zd9m75mjwbdy81zc386rr9k8s0im";
+    hash = "sha256-NQKNZsrZoMF+QL4tLms5NbUPZpgvkBDXjpfT9vug4yc=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/stups-zign/default.nix b/pkgs/development/python-modules/stups-zign/default.nix
index d381a2fcb2b1..fd1dd3d24deb 100644
--- a/pkgs/development/python-modules/stups-zign/default.nix
+++ b/pkgs/development/python-modules/stups-zign/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "zalando-stups";
     repo = "zign";
     rev = version;
-    sha256 = "1vk6pnprnd5lfx96hc2c1n7kwh99f260r730x4y2h7lamlv82fh4";
+    hash = "sha256-BDqBNq2KHig86WCcDIxwKUE+jw1MMGhSd7Q0m6+9Zu4=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/syncer/default.nix b/pkgs/development/python-modules/syncer/default.nix
index a6be21f7aa76..54f370ed459d 100644
--- a/pkgs/development/python-modules/syncer/default.nix
+++ b/pkgs/development/python-modules/syncer/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "miyakogi";
     repo = "syncer";
     rev = "v${version}";
-    sha256 = "sha256-3EYWy6LuZ/3i+9d0QaclCqWMMw5O3WzhTY3LUL5iMso=";
+    hash = "sha256-3EYWy6LuZ/3i+9d0QaclCqWMMw5O3WzhTY3LUL5iMso=";
   };
 
   # Tests require an not maintained package (xfail)
diff --git a/pkgs/development/python-modules/tailer/default.nix b/pkgs/development/python-modules/tailer/default.nix
index aa578fbb2f45..6678fda098d6 100644
--- a/pkgs/development/python-modules/tailer/default.nix
+++ b/pkgs/development/python-modules/tailer/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "six8";
     repo = "pytailer";
     rev = version;
-    sha256 = "1s5p5m3q9k7r1m0wx5wcxf20xzs0rj14qwg1ydwhf6adr17y2w5y";
+    hash = "sha256-vnDhT8hNGQd58+FxTILMQP8OhOuMl85BDfnMhEctt+g=";
   };
 
   checkPhase = ''
diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
index ac19a12d1eeb..8cc1a46759e2 100644
--- a/pkgs/development/python-modules/telfhash/default.nix
+++ b/pkgs/development/python-modules/telfhash/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "trendmicro";
     repo = "telfhash";
     rev = "v${version}";
-    sha256 = "124zajv43wx9l8rvdvmzcnbh0xpzmbn253pznpbjwvygfx16gq02";
+    hash = "sha256-AuBnQnfPby7Xtf+OIuyq/3YAl2W/7rYzoqnzQbZUn4g=";
   };
 
   # The tlsh library's name is just "tlsh"
diff --git a/pkgs/development/python-modules/tellduslive/default.nix b/pkgs/development/python-modules/tellduslive/default.nix
index c0fc7f44856d..c4828005511c 100644
--- a/pkgs/development/python-modules/tellduslive/default.nix
+++ b/pkgs/development/python-modules/tellduslive/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "molobrakos";
     repo = "tellduslive";
     tag = "v${version}";
-    sha256 = "sha256-fWL+VSvoT+dT0jzD8DZEMxzTlqj4TYGCJPLpeui5q64=";
+    hash = "sha256-fWL+VSvoT+dT0jzD8DZEMxzTlqj4TYGCJPLpeui5q64=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/termplotlib/default.nix b/pkgs/development/python-modules/termplotlib/default.nix
index a1a2192a7a19..89597a192666 100644
--- a/pkgs/development/python-modules/termplotlib/default.nix
+++ b/pkgs/development/python-modules/termplotlib/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "nschloe";
     repo = "termplotlib";
     rev = "v${version}";
-    sha256 = "1qfrv2w7vb2bbjvd5lqfq57c23iqkry0pwmif1ha3asmz330rja1";
+    hash = "sha256-QckMxvhVq6FgcLHyC3yeOA7BTsEO09K2XEusfbjY2eE=";
   };
 
   nativeBuildInputs = [ setuptools ];
diff --git a/pkgs/development/python-modules/test-tube/default.nix b/pkgs/development/python-modules/test-tube/default.nix
index 977b78e0080d..db9a89b61cfe 100644
--- a/pkgs/development/python-modules/test-tube/default.nix
+++ b/pkgs/development/python-modules/test-tube/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "williamFalcon";
     repo = "test-tube";
     rev = version;
-    sha256 = "0w60xarmcw06gc4002sy7bjfykdz34gbgniswxkl0lw8a1v0xn2m";
+    hash = "sha256-VdgOdlCIU0Bn5zratx4Zv03v5DpeCwAIewZwVrPqwHA=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/timeslot/default.nix b/pkgs/development/python-modules/timeslot/default.nix
index d504f0299ddf..d2390e18e2a3 100644
--- a/pkgs/development/python-modules/timeslot/default.nix
+++ b/pkgs/development/python-modules/timeslot/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage {
     owner = "ErikBjare";
     repo = "timeslot";
     rev = "af35445e96cbb2f3fb671a75aac6aa93e4e7e7a6";
-    sha256 = "sha256-GEhg2iMsYMfalT7L9TCd1KHU6oa/wTl5m3mRC0zOH9Q=";
+    hash = "sha256-GEhg2iMsYMfalT7L9TCd1KHU6oa/wTl5m3mRC0zOH9Q=";
   };
 
   pyproject = true;
diff --git a/pkgs/development/python-modules/tunigo/default.nix b/pkgs/development/python-modules/tunigo/default.nix
index f7aec298ffb9..bc58337b83ac 100644
--- a/pkgs/development/python-modules/tunigo/default.nix
+++ b/pkgs/development/python-modules/tunigo/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "trygveaa";
     repo = "python-tunigo";
     rev = "v${version}";
-    sha256 = "07q9girrjjffzkn8xj4l3ynf9m4psi809zf6f81f54jdb330p2fs";
+    hash = "sha256-2okLxlhNkuICcsb9BFDUl9TkrB+UyI7s/M5JmXN8CR8=";
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/unasync/default.nix b/pkgs/development/python-modules/unasync/default.nix
index 03df54ffb5ca..c6e111913a83 100644
--- a/pkgs/development/python-modules/unasync/default.nix
+++ b/pkgs/development/python-modules/unasync/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "python-trio";
     repo = "unasync";
     rev = "v${version}";
-    sha256 = "sha256-ZRvmX1fSfSJ1HNEymzhIuUi3tdjFmUoidfr0rN8c7tk=";
+    hash = "sha256-ZRvmX1fSfSJ1HNEymzhIuUi3tdjFmUoidfr0rN8c7tk=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/unpaddedbase64/default.nix b/pkgs/development/python-modules/unpaddedbase64/default.nix
index 1eac8eccd9cd..02e1097a1895 100644
--- a/pkgs/development/python-modules/unpaddedbase64/default.nix
+++ b/pkgs/development/python-modules/unpaddedbase64/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "matrix-org";
     repo = "python-${pname}";
     tag = "v${version}";
-    sha256 = "1n6har8pxv0mqb96lanzihp1xf76aa17jw3977drb1fgz947pnmz";
+    hash = "sha256-v9p7SPrPhZXbOWlweYJS5rgeLozfKmrSwhXsflFW0Ng=";
   };
 
   nativeBuildInputs = [ poetry-core ];
diff --git a/pkgs/development/python-modules/upnpy/default.nix b/pkgs/development/python-modules/upnpy/default.nix
index a2b6460746d6..f0ed979e681f 100644
--- a/pkgs/development/python-modules/upnpy/default.nix
+++ b/pkgs/development/python-modules/upnpy/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "5kyc0d3r";
     repo = "upnpy";
     rev = "v${version}";
-    sha256 = "17rqcmmwsl0m4722b1cr74f80kqwq7cgxsy7lq9c88zf6srcgjsf";
+    hash = "sha256-TsvHsjbuI8QSpsfr/tjBHE+AHDmZhSXEIRVQzWtlOJ8=";
   };
 
   # Project has not published tests yet
diff --git a/pkgs/development/python-modules/urlpy/default.nix b/pkgs/development/python-modules/urlpy/default.nix
index db8bd94e8879..3964cd352ef2 100644
--- a/pkgs/development/python-modules/urlpy/default.nix
+++ b/pkgs/development/python-modules/urlpy/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "nexB";
     repo = "urlpy";
     rev = "v${version}";
-    sha256 = "962jLyx+/GS8wrDPzG2ONnHvtUG5Pqe6l1Z5ml63Cmg=";
+    hash = "sha256-962jLyx+/GS8wrDPzG2ONnHvtUG5Pqe6l1Z5ml63Cmg=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/development/python-modules/versiontag/default.nix b/pkgs/development/python-modules/versiontag/default.nix
index 1a8535b10f56..124a516db206 100644
--- a/pkgs/development/python-modules/versiontag/default.nix
+++ b/pkgs/development/python-modules/versiontag/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "thelabnyc";
     repo = "python-versiontag";
     rev = "r${version}";
-    sha256 = "1axv2214ykgv5adajv10v2zy5fr9v77db54rkik6ja29p66zl90n";
+    hash = "sha256-FiT6jblJKGlmnJmU1c7ZKbviv9ggbKmaKvtNT4IQu6s=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/viewstate/default.nix b/pkgs/development/python-modules/viewstate/default.nix
index b42703cb038a..e7d622c9e213 100644
--- a/pkgs/development/python-modules/viewstate/default.nix
+++ b/pkgs/development/python-modules/viewstate/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "yuvadm";
     repo = "viewstate";
     tag = "v${version}";
-    sha256 = "sha256-fvqz03rKkA2WVVXU74eo0otnuRseE83cv6pw3rMso34=";
+    hash = "sha256-fvqz03rKkA2WVVXU74eo0otnuRseE83cv6pw3rMso34=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/xvfbwrapper/default.nix b/pkgs/development/python-modules/xvfbwrapper/default.nix
index 4163f2e3197f..8383475487a2 100644
--- a/pkgs/development/python-modules/xvfbwrapper/default.nix
+++ b/pkgs/development/python-modules/xvfbwrapper/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "cgoldberg";
     repo = "xvfbwrapper";
     tag = version;
-    sha256 = "sha256-iqWDXDzoGAs6Ze1XHrM3HzeqTHbiYU2/CpeZQNzwl0s=";
+    hash = "sha256-iqWDXDzoGAs6Ze1XHrM3HzeqTHbiYU2/CpeZQNzwl0s=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
index 39a6579dd7c5..5b86df244fa9 100644
--- a/pkgs/development/python-modules/yowsup/default.nix
+++ b/pkgs/development/python-modules/yowsup/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "tgalal";
     repo = "yowsup";
     tag = "v${version}";
-    sha256 = "1pz0r1gif15lhzdsam8gg3jm6zsskiv2yiwlhaif5rl7lv3p0v7q";
+    hash = "sha256-+Gxwx6aH5uKigpRHL3acWn9T5XgPVaXbh7QEF1/I4N8=";
   };
 
   pythonRelaxDeps = true;
