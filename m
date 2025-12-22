From: "Marlon Rosenberg" <marlon.rosenberg@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-outdated: 4.6.4 -> 4.6.9
Date: Mon, 22 Dec 2025 13:34:40 +0000
Message-ID: <473291.patch.b81bb0890016@nixpkgs.nixlore.dev>
In-Reply-To: <473291@nixpkgs.nixlore.dev>
References: <473291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473291/commits/b81bb0890016b4652413887c509d04337113792e
X-GitHub-Login: Sc3l3t0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotnet-outdated/deps.json   | 187 --------------------
 pkgs/by-name/do/dotnet-outdated/package.nix |  38 +---
 2 files changed, 8 insertions(+), 217 deletions(-)
 delete mode 100644 pkgs/by-name/do/dotnet-outdated/deps.json

diff --git a/pkgs/by-name/do/dotnet-outdated/deps.json b/pkgs/by-name/do/dotnet-outdated/deps.json
deleted file mode 100644
index 15ea0e4232a4..000000000000
--- a/pkgs/by-name/do/dotnet-outdated/deps.json
+++ /dev/null
@@ -1,187 +0,0 @@
-[
-  {
-    "pname": "CsvHelper",
-    "version": "30.0.1",
-    "sha256": "0v01s672zcrd3fjwzh14dihbal3apzyg3dc80k05a90ljk8yh9wl"
-  },
-  {
-    "pname": "McMaster.Extensions.CommandLineUtils",
-    "version": "4.0.2",
-    "sha256": "1x2a60vjq0n6mb7bfjlggbvp8vpq0m7ls5x4bwff2g2qxhw09rbv"
-  },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "7.0.0",
-    "sha256": "1waiggh3g1cclc81gmjrqbh128kwfjky3z79ma4bd2ms9pa3gvfm"
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "7.0.0",
-    "sha256": "121zs4jp8iimgbpzm3wsglhjwkc06irg1pxy8c1zcdlsg34cfq1p"
-  },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "7.0.0",
-    "sha256": "181d7mp9307fs17lyy42f8cxnjwysddmpsalky4m0pqxcimnr6g7"
-  },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "sha256": "0xrwysmrn4midrjal8g2hr1bbg38iyisl0svamb11arqws4w2bw7"
-  },
-  {
-    "pname": "NuGet.Common",
-    "version": "6.8.0",
-    "sha256": "0l3ij8iwy7wj6s7f93lzi9168r4wz8zyin6a08iwgk7hvq44cia1"
-  },
-  {
-    "pname": "NuGet.Configuration",
-    "version": "6.8.0",
-    "sha256": "0x03p408smkmv1gv7pmvsia4lkn0xaj4wfrkl58pjf8bbv51y0yw"
-  },
-  {
-    "pname": "NuGet.Credentials",
-    "version": "6.8.0",
-    "sha256": "0dypmdkibgm5d9imhjnpgpdi6kmg6cnlvc7lc9w4v7ijflril15l"
-  },
-  {
-    "pname": "NuGet.DependencyResolver.Core",
-    "version": "6.8.0",
-    "sha256": "0da44ni1g6s3fkzmhymbcv98fcpd31bfmivq4cg90d0wiig85wvw"
-  },
-  {
-    "pname": "NuGet.Frameworks",
-    "version": "6.8.0",
-    "sha256": "0i2xvhgkjkjr496i3pg8hamwv6505fia45qhn7jg5m01wb3cvsjl"
-  },
-  {
-    "pname": "NuGet.LibraryModel",
-    "version": "6.8.0",
-    "sha256": "13qn64jckc9fd7yx5nwsxpj1i9gndlks35w0bdsfy8gc791wqdy4"
-  },
-  {
-    "pname": "NuGet.Packaging",
-    "version": "6.8.0",
-    "sha256": "031z4s905bxi94h3f0qy4j1b6jxdxgqgpkzqvvpfxch07szxcbim"
-  },
-  {
-    "pname": "NuGet.ProjectModel",
-    "version": "6.8.0",
-    "sha256": "1619jxp12cggspnwpk2x99s6h4z7gbc6kyngkij5cjd5wwc05haj"
-  },
-  {
-    "pname": "NuGet.Protocol",
-    "version": "6.8.0",
-    "sha256": "1d7hpdhrwv2fj7kzhqs6bp03vq9krv87jgxdhz0n9mih3zank4y0"
-  },
-  {
-    "pname": "NuGet.Versioning",
-    "version": "6.8.0",
-    "sha256": "1sd25h46fd12ng780r02q4ijcx1imkb53kj1y2y7cwg5myh537ks"
-  },
-  {
-    "pname": "System.Buffers",
-    "version": "4.5.1",
-    "sha256": "04kb1mdrlcixj9zh1xdi5as0k0qi8byr5mi3p3jcxx72qz93s2y3"
-  },
-  {
-    "pname": "System.ComponentModel.Annotations",
-    "version": "5.0.0",
-    "sha256": "021h7x98lblq9avm1bgpa4i31c2kgsa7zn4sqhxf39g087ar756j"
-  },
-  {
-    "pname": "System.Formats.Asn1",
-    "version": "6.0.0",
-    "sha256": "1vvr7hs4qzjqb37r0w1mxq7xql2b17la63jwvmgv65s1hj00g8r9"
-  },
-  {
-    "pname": "System.IO.Abstractions",
-    "version": "19.2.64",
-    "sha256": "1hgii2s97wima8cx2nabvmsg7ij6rl23x436zb9naj97kssfyxw4"
-  },
-  {
-    "pname": "System.IO.FileSystem.AccessControl",
-    "version": "5.0.0",
-    "sha256": "0ixl68plva0fsj3byv76bai7vkin86s6wyzr8vcav3szl862blvk"
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.4",
-    "sha256": "14gbbs22mcxwggn0fcfs1b062521azb9fbb7c113x0mq6dzq9h6y"
-  },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.5",
-    "sha256": "08jsfwimcarfzrhlyvjjid61j02irx6xsklf32rv57x2aaikvx0h"
-  },
-  {
-    "pname": "System.Numerics.Vectors",
-    "version": "4.4.0",
-    "sha256": "0rdvma399070b0i46c4qq1h2yvjj3k013sqzkilz4bz5cwmx1rba"
-  },
-  {
-    "pname": "System.Numerics.Vectors",
-    "version": "4.5.0",
-    "sha256": "1kzrj37yzawf1b19jq0253rcs8hsq1l2q8g69d7ipnhzb0h97m59"
-  },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "4.5.3",
-    "sha256": "1afi6s2r1mh1kygbjmfba6l4f87pi5sg13p4a48idqafli94qxln"
-  },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.0.0",
-    "sha256": "0qm741kh4rh57wky16sq4m0v05fxmkjjr87krycf5vp9f0zbahbc"
-  },
-  {
-    "pname": "System.Security.AccessControl",
-    "version": "5.0.0",
-    "sha256": "17n3lrrl6vahkqmhlpn3w20afgz09n7i6rv0r3qypngwi7wqdr5r"
-  },
-  {
-    "pname": "System.Security.Cryptography.Cng",
-    "version": "5.0.0",
-    "sha256": "06hkx2za8jifpslkh491dfwzm5dxrsyxzj5lsc0achb6yzg4zqlw"
-  },
-  {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "6.0.4",
-    "sha256": "0hh5h38pnxmlrnvs72f2hzzpz4b2caiiv6xf8y7fzdg84r3imvfr"
-  },
-  {
-    "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "4.4.0",
-    "sha256": "1q8ljvqhasyynp94a1d7jknk946m20lkwy2c3wa8zw2pc517fbj6"
-  },
-  {
-    "pname": "System.Security.Principal.Windows",
-    "version": "5.0.0",
-    "sha256": "1mpk7xj76lxgz97a5yg93wi8lj0l8p157a5d50mmjy3gbz1904q8"
-  },
-  {
-    "pname": "System.Text.Encodings.Web",
-    "version": "7.0.0",
-    "sha256": "1151hbyrcf8kyg1jz8k9awpbic98lwz9x129rg7zk1wrs6vjlpxl"
-  },
-  {
-    "pname": "System.Text.Json",
-    "version": "7.0.3",
-    "sha256": "0zjrnc9lshagm6kdb9bdh45dmlnkpwcpyssa896sda93ngbmj8k9"
-  },
-  {
-    "pname": "System.Threading.Tasks.Extensions",
-    "version": "4.5.4",
-    "sha256": "0y6ncasgfcgnjrhynaf0lwpkpkmv4a07sswwkwbwb5h7riisj153"
-  },
-  {
-    "pname": "TestableIO.System.IO.Abstractions",
-    "version": "19.2.64",
-    "sha256": "0ayrz1n777cgjgnp4iff90z43s9w3df62r93nkxg6wkga8v0dyr5"
-  },
-  {
-    "pname": "TestableIO.System.IO.Abstractions.Wrappers",
-    "version": "19.2.64",
-    "sha256": "0l2lv45mcr54b8h37bwqag9n9qbh8vyyxz88mw6pcdz2k3z475jc"
-  }
-]
diff --git a/pkgs/by-name/do/dotnet-outdated/package.nix b/pkgs/by-name/do/dotnet-outdated/package.nix
index 71e44f8984ca..254f59463939 100644
--- a/pkgs/by-name/do/dotnet-outdated/package.nix
+++ b/pkgs/by-name/do/dotnet-outdated/package.nix
@@ -1,44 +1,22 @@
 {
   lib,
-  fetchFromGitHub,
-  buildDotnetModule,
+  buildDotnetGlobalTool,
   dotnetCorePackages,
 }:
-buildDotnetModule rec {
+buildDotnetGlobalTool rec {
   pname = "dotnet-outdated";
-  version = "4.6.4";
+  nugetName = "dotnet-outdated-tool";
+  version = "4.6.9";
 
-  src = fetchFromGitHub {
-    owner = "dotnet-outdated";
-    repo = "dotnet-outdated";
-    rev = "v${version}";
-    hash = "sha256-Ah5VOCIkSRkeDWk/KYHIc/OELo0T/HuJl0LEUiumlu0=";
-  };
-
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-  useDotnetFromEnv = true;
-
-  nugetDeps = ./deps.json;
-
-  projectFile = "src/DotNetOutdated/DotNetOutdated.csproj";
-  executables = "dotnet-outdated";
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
-  dotnetFlags = [ "-p:TargetFrameworks=net8.0" ];
-  dotnetInstallFlags = [
-    "--framework"
-    "net8.0"
-  ];
+  nugetHash = "sha256-LVe/b18hxM9A0Kni6Kl4sE38KgzIihDuc+xRw8qaKv0=";
 
   meta = {
     description = ".NET Core global tool to display and update outdated NuGet packages in a project";
+    downloadPage = "https://www.nuget.org/packages/dotnet-outdated-tool";
     homepage = "https://github.com/dotnet-outdated/dotnet-outdated";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      # deps
-      binaryBytecode
-      binaryNativeCode
-    ];
+    changelog = "https://github.com/dotnet-outdated/dotnet-outdated/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilioziniades ];
     mainProgram = "dotnet-outdated";
