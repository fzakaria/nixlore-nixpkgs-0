From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: 2.337.0 -> 2.338.0
Date: Wed, 14 Oct 2026 20:06:33 +0000
Message-ID: <574127.patch.f5d6d3d5320c@nixpkgs.nixlore.dev>
In-Reply-To: <574127@nixpkgs.nixlore.dev>
References: <574127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574127/commits/f5d6d3d5320c3cb5b35baf5bf6374e21248c1a45
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/actions/runner/releases/tag/v2.338.0
(cherry picked from commit cfa818fec3b9c49f7145ae6b8b5aeefedf5eb5d2)
---
 pkgs/by-name/gi/github-runner/deps.json   | 140 ++++++++++++----------
 pkgs/by-name/gi/github-runner/package.nix |   4 +-
 2 files changed, 77 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/gi/github-runner/deps.json b/pkgs/by-name/gi/github-runner/deps.json
index cb6709a350b4..1768142a4ce7 100644
--- a/pkgs/by-name/gi/github-runner/deps.json
+++ b/pkgs/by-name/gi/github-runner/deps.json
@@ -1,23 +1,28 @@
 [
+  {
+    "pname": "Apache.Arrow",
+    "version": "22.1.0",
+    "hash": "sha256-g16EEX6lyK/O9MlN79klVuANhct5fwnk0TlaSJxUyp8="
+  },
   {
     "pname": "Azure.Core",
-    "version": "1.55.0",
-    "hash": "sha256-6lPqo+pNn0R1JOhlfg7KwD33Do43y2e1hxK0gX6fvhU="
+    "version": "1.60.0",
+    "hash": "sha256-mn3fR5TJDTCZrPfqzz2ZNeIKYs9arMh+r02ST9MsoPw="
   },
   {
     "pname": "Azure.Storage.Blobs",
-    "version": "12.29.2",
-    "hash": "sha256-eyEuuX8CjJfU5FCzxedc4F3oFMAAeIHcL28rurYCDc4="
+    "version": "12.30.0",
+    "hash": "sha256-BHSNl5yzqEy74WQ/gORjvlwRuKurnBbyK/WWDfePVnY="
   },
   {
     "pname": "Azure.Storage.Common",
-    "version": "12.28.0",
-    "hash": "sha256-I1LbKRdd9OLXZRP4jsp3A4WiI4ZVrEA640wqcPry81c="
+    "version": "12.29.0",
+    "hash": "sha256-/l8dJ//1lgvpMuTDZVfbEhL6Wk6xqflnB24UX1QGOZ4="
   },
   {
     "pname": "Castle.Core",
-    "version": "5.1.1",
-    "hash": "sha256-oVkQB+ON7S6Q27OhXrTLaxTL0kWB58HZaFFuiw4iTrE="
+    "version": "5.2.1",
+    "hash": "sha256-uNe//PCnYGLhxxQpLDyTQuoIH5u7dGDlyjc2wqAQ4D4="
   },
   {
     "pname": "Microsoft.AspNet.WebApi.Client",
@@ -31,13 +36,13 @@
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "10.0.3",
-    "hash": "sha256-+wTcmczUD1qSnnWZ1miijr62/glcRbNWRpEZh/OBU2g="
+    "version": "10.0.9",
+    "hash": "sha256-grzyENbFc7Ct0dgmUgSn1Tr3ndM1fdlQGiSBLzYtC9c="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
-    "version": "10.0.11",
-    "hash": "sha256-+kdPkD18wpCVndcfoGinCINcr2Yk8Txl0RbJ3gYrNUc="
+    "version": "10.0.12",
+    "hash": "sha256-DGpOj14Tsf8ZH1kPjSg/zV74tApYX8T39gpAtb/IL+Y="
   },
   {
     "pname": "Microsoft.CodeCoverage",
@@ -46,68 +51,78 @@
   },
   {
     "pname": "Microsoft.DevTunnels.Connections",
-    "version": "1.3.51",
-    "hash": "sha256-0XsrCanwQ4E4BueU4njF0K8Ovczf9K4/mw9EhTxnzPM="
+    "version": "1.3.60",
+    "hash": "sha256-OrgGis6JNy+g1FYgTEPvn6JxNpkolCe4DbO5kM1gMfs="
   },
   {
     "pname": "Microsoft.DevTunnels.Contracts",
-    "version": "1.3.51",
-    "hash": "sha256-O2JYXYxzjj4AooGdWsEQ8WgE8IxvPz9L58GJcIVPHF8="
+    "version": "1.3.60",
+    "hash": "sha256-oIWKhulBptwzYcyibZGtdhuoq7n2C5v6Bu09dIbf+RM="
   },
   {
     "pname": "Microsoft.DevTunnels.Management",
-    "version": "1.3.51",
-    "hash": "sha256-AA6t3lboBSdBYTON2QCEBOYoNW9GPh8OquUiQkBogeE="
+    "version": "1.3.60",
+    "hash": "sha256-WgSj2vTYuzXr6zZgm8Qo/c/PRXyDB613bdk/58+j8L8="
   },
   {
     "pname": "Microsoft.DevTunnels.Ssh",
-    "version": "3.12.40",
-    "hash": "sha256-EB/1D5evYbXJ/1jkeUeLgvOQtuPdT+xaJ4P6Na2vd+Q="
+    "version": "3.12.42",
+    "hash": "sha256-Py4vo6/78nlZHhIAKJ+DJHJXV7wHTVqQvk5HTc7219c="
   },
   {
     "pname": "Microsoft.DevTunnels.Ssh.Tcp",
-    "version": "3.12.40",
-    "hash": "sha256-UrNqqNYxCNUUO4rCs4PsWX4naaJv3mD+eLf0Dxg1PSg="
+    "version": "3.12.42",
+    "hash": "sha256-U6SeZG084uRYrJLeI3vg1zcPf+tjKSxeDeR+MrBBQOY="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-OfcPeDv7RJvvv7ns+wCMAQCdG/He2KtxV6MRlwvp35I="
+    "version": "10.0.9",
+    "hash": "sha256-pliaksEAQdxyPURUVSlXpfF3LzJB93zHaeEDsaF5QJE="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
     "version": "10.0.3",
     "hash": "sha256-ShB94jEtsq5X5r6xDZQ+wotZYG3OPKOCHNGy4B7NVFs="
   },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.9",
+    "hash": "sha256-YzQpGAsrjLU18s016LmM7DMJKml0MzKl1bPPYJ/erEk="
+  },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-JglKtC6+jfiggRUU5AXC6mR0cW1t3M33wR7WXKyJjBs="
+    "version": "10.0.9",
+    "hash": "sha256-OoBCatkSA+QWbMfyFxeuEOIHb04ukPH32gNfCUsar2M="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-uWAZh/RdMEiwTM2311KlDKK2LBo81tIYXPTUzJXbceA="
+    "version": "10.0.9",
+    "hash": "sha256-slMiJSmykMXcy0pu/uvoCaOw7BiyBUZQWZ216ERhZok="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.3",
-    "hash": "sha256-d8zXyTfgVdok+Cgg5EC04DH4iPQtLxlU9CsGy5+dr6s="
+    "version": "10.0.9",
+    "hash": "sha256-wbVJw22JPxh8YXSeXCQdrbYE4ofPi0h6O8ZN/gyQ6CE="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "10.0.3",
     "hash": "sha256-lIStSIPTxaoCRoUBHsBPXZbuVj5io02390Wkyepyflw="
   },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.9",
+    "hash": "sha256-su2q/OZuG7nB3wnUTVcimy3oHSdetFh4hhmjI3f/ym8="
+  },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.3",
-    "hash": "sha256-KDYaVBSdNEuhs3U164RV0n20cjwrpi7uI71B0j/UFsA="
+    "version": "10.0.9",
+    "hash": "sha256-/fc1g1SDJI81nOZRS7W4LZIAC0ssmasqaWhgJK+9rRs="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.3",
-    "hash": "sha256-w0G+IW9kz70ug1BEuJTeS1N7werQhms3gQl6ODzNIpQ="
+    "version": "10.0.9",
+    "hash": "sha256-WEPtmlEexm6QSFR4ITlBHuUD5/bqMfecOxFe5hkbAPU="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -116,13 +131,13 @@
   },
   {
     "pname": "Microsoft.Identity.Client",
-    "version": "4.83.1",
-    "hash": "sha256-WDt1xgK5hdxSYg6cIK5wXtY4/PB+BaT393gNLawzE8A="
+    "version": "4.84.2",
+    "hash": "sha256-pYMBMwhrWf/uIVNfov3RpmEAFlkR+fpskUWMf6HlU1M="
   },
   {
     "pname": "Microsoft.Identity.Client.Extensions.Msal",
-    "version": "4.83.1",
-    "hash": "sha256-t4hG5KSzfBfhfZ7dJDBS2wr7v2nnDwRjPs78ZziM/b8="
+    "version": "4.84.2",
+    "hash": "sha256-uWEQFyhstCu9XzxuVd327KZI+6hCbXlfQDDW4QrfPCc="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
@@ -231,8 +246,8 @@
   },
   {
     "pname": "Moq",
-    "version": "4.20.72",
-    "hash": "sha256-+uAc/6xtzij9YnmZrhZwc+4vUgx6cppZsWQli3CGQ8o="
+    "version": "4.21.0",
+    "hash": "sha256-Jm2ZIEAxGRuEloX6yqa/qtKMuaSD956bmZ96GIVbmms="
   },
   {
     "pname": "NETStandard.Library",
@@ -526,8 +541,8 @@
   },
   {
     "pname": "System.ClientModel",
-    "version": "1.11.0",
-    "hash": "sha256-wLbZlxAXOzKtjrdwrzvBdBTujt1QRwwGlbAa+Jx4PCc="
+    "version": "1.14.0",
+    "hash": "sha256-r0vVFXVIk+dUicWBhsVBDUsvnrLZKbRWHuH4bprcnS8="
   },
   {
     "pname": "System.Collections",
@@ -571,8 +586,8 @@
   },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "10.0.3",
-    "hash": "sha256-YQzu50E7/1slw8IcFkVpQd33/IyWw1hJapTIscnoF5Q="
+    "version": "10.0.9",
+    "hash": "sha256-atVKtt+sHv0bAcJwchFYYT5PO/dcDnaeidrN42GqgSg="
   },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
@@ -611,8 +626,8 @@
   },
   {
     "pname": "System.Formats.Asn1",
-    "version": "10.0.11",
-    "hash": "sha256-AQ14gRr3Uyn/FsLbc1jUvIE9XzHaudYBiIy9HmOwuYc="
+    "version": "10.0.12",
+    "hash": "sha256-d4veARxgGKXvZXjLgIhAnRa9hrzjLT7dj/HEh1g5dWE="
   },
   {
     "pname": "System.Globalization",
@@ -686,13 +701,13 @@
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.3",
-    "hash": "sha256-IK2hZpaQysKYAoM0AbEVgTwla5hhqaop7360Tb2tZzk="
+    "version": "10.0.9",
+    "hash": "sha256-DjQNrB0BGxnzZ2zE72C2E94xRFmcJLsM3sbLbiQOHPs="
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "10.0.3",
-    "hash": "sha256-+LsHlaUFMFVb60U7GFcvD1l7IpEcjdm1+Iw2g+qrUik="
+    "version": "10.0.9",
+    "hash": "sha256-mOoa73lPXvGGA56igef9alNU/nc+nQEOHPJu44dHepc="
   },
   {
     "pname": "System.IO.Pipelines",
@@ -716,8 +731,8 @@
   },
   {
     "pname": "System.Memory.Data",
-    "version": "10.0.3",
-    "hash": "sha256-HefKyCuNJ7bONOVqGi2WScG6XIoFyfGSwTQM9Ol06+U="
+    "version": "10.0.9",
+    "hash": "sha256-YG/jwFNDCP9VD35Ap18tQGyQmPlbSdA7Ut3gilMSglc="
   },
   {
     "pname": "System.Net.Http",
@@ -911,8 +926,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.11",
-    "hash": "sha256-+L6ZL7/9VeyMlOJDcNjV/Rb7FMxXctLekfWROU0tMIM="
+    "version": "10.0.12",
+    "hash": "sha256-p8X7daytFESON+fislwXbz7Z/A4SPwMIt4N1TlbxNfs="
   },
   {
     "pname": "System.Security.Cryptography.Primitives",
@@ -966,8 +981,8 @@
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "10.0.11",
-    "hash": "sha256-qkR7i03teRNMKtmSc0Ap4NnC3CMsuhfbCaDL/8c7U2E="
+    "version": "10.0.12",
+    "hash": "sha256-EGamtv/G2JGE7IOXiXHalYaXHVR6r8eYv5RRz2Y4nuA="
   },
   {
     "pname": "System.Text.Encoding.Extensions",
@@ -981,13 +996,13 @@
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "10.0.3",
-    "hash": "sha256-TuOSPfi9dfFnHvH5++zIi30JpRERp35HFpm2R0NWUAk="
+    "version": "10.0.9",
+    "hash": "sha256-YBpgyDvUYB44J84TtkIJkDh4c42grtn9fmxgV073FxQ="
   },
   {
     "pname": "System.Text.Json",
-    "version": "10.0.3",
-    "hash": "sha256-E1gPHMAuk2tR4cyScCfsSlDDerhlLAQCUZZMiByIk18="
+    "version": "10.0.9",
+    "hash": "sha256-7LNfBJ5Q/yxOuFa6d0mEIBNJEfO/UN5J13qbIFIo/5A="
   },
   {
     "pname": "System.Text.RegularExpressions",
@@ -1039,11 +1054,6 @@
     "version": "4.0.1-rc2-24027",
     "hash": "sha256-B3qiX7GvZ6wU9lyg4BEQhspVq0LGcF/W4H+4RwWJfBo="
   },
-  {
-    "pname": "System.ValueTuple",
-    "version": "4.5.0",
-    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
-  },
   {
     "pname": "System.Xml.ReaderWriter",
     "version": "4.0.11-rc2-24027",
diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 570d43f8aede..29956f85c25a 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -35,13 +35,13 @@ assert builtins.all (
 
 buildDotnetModule (finalAttrs: {
   pname = "github-runner";
-  version = "2.337.0";
+  version = "2.338.0";
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aM8GmgCkjgaipEDBjC5v6U61WPjCAdKnPEGQypfTzmA=";
+    hash = "sha256-AUbJ/nB6vuaY5/KMIv09cfLVvPqSF4ca168r2M7UJ8Q=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse HEAD > $out/.git-revision
