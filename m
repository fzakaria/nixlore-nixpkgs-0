From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpf-check: init at 3.11.1
Date: Mon, 16 Nov 2026 02:00:36 +0000
Message-ID: <588848.patch.43ce94ad1918@nixpkgs.nixlore.dev>
In-Reply-To: <588848@nixpkgs.nixlore.dev>
References: <588848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588848/commits/43ce94ad191856465efc36c8cf957b3d07497db9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpf-check/deps.json   | 212 ++++++++++++++++++++++++++
 pkgs/by-name/mp/mpf-check/package.nix |  74 +++++++++
 2 files changed, 286 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpf-check/deps.json
 create mode 100644 pkgs/by-name/mp/mpf-check/package.nix

diff --git a/pkgs/by-name/mp/mpf-check/deps.json b/pkgs/by-name/mp/mpf-check/deps.json
new file mode 100644
index 000000000000..072d8c25d236
--- /dev/null
+++ b/pkgs/by-name/mp/mpf-check/deps.json
@@ -0,0 +1,212 @@
+[
+  {
+    "pname": "BinaryObjectScanner",
+    "version": "3.9.0",
+    "hash": "sha256-GQuyx5l5yZlWFRiFs7fJ8zNlLe7/5sTLc2urjXrysGQ="
+  },
+  {
+    "pname": "Blake3",
+    "version": "3.0.2",
+    "hash": "sha256-ZDgpdZQdFjmjyd17MUdFN7W1yL/TCiulNcjnn+PUS4Y="
+  },
+  {
+    "pname": "BouncyCastle.NetCore",
+    "version": "2.2.1",
+    "hash": "sha256-JZF/KqpEZWsHkqV/Ma9VH/eqT7Crz4ajh624PCRiCZQ="
+  },
+  {
+    "pname": "GrindCore",
+    "version": "0.9.0",
+    "hash": "sha256-JQPUz0wyL+V+1ne0B6BIKciXVTkTSaN1dj/9HvJZTpQ="
+  },
+  {
+    "pname": "GrindCore.SharpCompress",
+    "version": "0.50.5",
+    "hash": "sha256-0+z4bGfkt8tT02bDeWVGYzKULfWp5cr2NYGC8PBkRCY="
+  },
+  {
+    "pname": "LibIRD",
+    "version": "1.1.0",
+    "hash": "sha256-MiSqmY3zskqac340m4acgeu39OyfPwWSq6cIBg+Eh/Y="
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.11.0",
+    "hash": "sha256-LtwMOSvgnnrJqb5Eitfe2NzDTfyL/aA1+6ME3QuHsWg="
+  },
+  {
+    "pname": "Microsoft.CodeCoverage",
+    "version": "18.9.0",
+    "hash": "sha256-fubaxGJ8F22BnbJGfx9B7DVZcKPqHopri6eD6gcvwz0="
+  },
+  {
+    "pname": "Microsoft.Management.Infrastructure",
+    "version": "3.0.0",
+    "hash": "sha256-vVpri69Zhd5h8B7wP9skDsgX5V7TsKI39yLXjWXqsnI="
+  },
+  {
+    "pname": "Microsoft.Management.Infrastructure.Runtime.Unix",
+    "version": "3.0.0",
+    "hash": "sha256-tPlZutCN+abmgMMyAPXO/nwbgiKibrE00zjeC1ZUJas="
+  },
+  {
+    "pname": "Microsoft.Management.Infrastructure.Runtime.Win",
+    "version": "3.0.0",
+    "hash": "sha256-cgbo8wyCQGb7NKl3lbqI5HM6aVjp4I+6dG4DXvYHXzQ="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.11.0",
+    "hash": "sha256-/1MSqQk5mBfbireHE56TXAFtZcCnUguJzCbXdcWfTac="
+  },
+  {
+    "pname": "Microsoft.NET.Test.Sdk",
+    "version": "18.9.0",
+    "hash": "sha256-PBkxJ1SimRYLr8sZIQTFdxmEnwVYmzrl/tLiHbz09bA="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.0",
+    "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
+  },
+  {
+    "pname": "Microsoft.NETCore.Platforms",
+    "version": "1.1.1",
+    "hash": "sha256-8hLiUKvy/YirCWlFwzdejD2Db3DaXhHxT7GSZx/znJg="
+  },
+  {
+    "pname": "Microsoft.NETCore.Targets",
+    "version": "1.1.0",
+    "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.11.0",
+    "hash": "sha256-0GvcoaIgSzFC852Y45MaAeC8X1fm9TYZefnCo5gV9Xg="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.ObjectModel",
+    "version": "18.9.0",
+    "hash": "sha256-/RJOUlUCKDgC0qZ9ALc3nTm7nGa6hFktzxm3OQDscIo="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.11.0",
+    "hash": "sha256-9FCOMysBeMWKtTlNdbt24pIQhd+9GUJi/WTAdp9KjMM="
+  },
+  {
+    "pname": "Microsoft.TestPlatform.TestHost",
+    "version": "18.9.0",
+    "hash": "sha256-RSJCqMGYoaT0XlSij6PEyjqAuSSbvN8sAv2bgYwC0e4="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
+  {
+    "pname": "runtime.native.System",
+    "version": "4.3.0",
+    "hash": "sha256-ZBZaodnjvLXATWpXXakFgcy6P+gjhshFXmglrL5xD5Y="
+  },
+  {
+    "pname": "runtime.native.System.Net.Http",
+    "version": "4.3.0",
+    "hash": "sha256-c556PyheRwpYhweBjSfIwEyZHnAUB8jWioyKEcp/2dg="
+  },
+  {
+    "pname": "runtime.native.System.Security.Cryptography.OpenSsl",
+    "version": "4.3.2",
+    "hash": "sha256-xqF6LbbtpzNC9n1Ua16PnYgXHU0LvblEROTfK4vIxX8="
+  },
+  {
+    "pname": "SabreTools.CommandLine",
+    "version": "1.5.0",
+    "hash": "sha256-eoukeosbMVvBUXiPSlMuH9Cg6LxHJuR2BexCTtM/awA="
+  },
+  {
+    "pname": "SabreTools.Hashing",
+    "version": "2.0.0",
+    "hash": "sha256-htFdL9swp5fWpSgPukA8nA/R2lIFTGwD3zrF42P3O30="
+  },
+  {
+    "pname": "SabreTools.Hashing",
+    "version": "2.1.0",
+    "hash": "sha256-XVg8UEMw/mCv/nPZJ0fyV7KnoLj+bX404g8ZQWuD36M="
+  },
+  {
+    "pname": "SabreTools.IO",
+    "version": "2.3.0",
+    "hash": "sha256-WXh174RRUn80n2jkecr5a+cAa8eS1FualgZEy1tH7r4="
+  },
+  {
+    "pname": "SabreTools.RedumpLib",
+    "version": "3.4.0",
+    "hash": "sha256-rK7t8UzCLCYceoXHtGyDlr0eiV64KpNfhO8urximR28="
+  },
+  {
+    "pname": "SabreTools.Serialization",
+    "version": "3.2.0",
+    "hash": "sha256-y0u8O/o8Dvfaf/EtMt2WamfF+0SjOIPux8sKtMy8mZc="
+  },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "10.0.11",
+    "hash": "sha256-/jfgyL1M+xs27yRJeg/RJimNSHuzuiqhV241pvfooac="
+  },
+  {
+    "pname": "System.Net.Http",
+    "version": "4.3.4",
+    "hash": "sha256-FMoU0K7nlPLxoDju0NL21Wjlga9GpnAoQjsFhFYYt00="
+  },
+  {
+    "pname": "System.Text.Encoding.CodePages",
+    "version": "10.0.13",
+    "hash": "sha256-7oBfJL4SDHiuEwUh9xko9rfo+UQIXFGsEBDoLqYFsmA="
+  },
+  {
+    "pname": "xunit",
+    "version": "2.9.3",
+    "hash": "sha256-BPrpSbjlIB7PoH+ocCusqMDrMZgRQZSzeTeJzHK/I9c="
+  },
+  {
+    "pname": "xunit.abstractions",
+    "version": "2.0.3",
+    "hash": "sha256-0D1y/C34iARI96gb3bAOG8tcGPMjx+fMabTPpydGlAM="
+  },
+  {
+    "pname": "xunit.analyzers",
+    "version": "2.2.0",
+    "hash": "sha256-ZtPDtkLh8c6qcCwOHYkB2Rgmi/F3aQvCcKNNaAsj0iU="
+  },
+  {
+    "pname": "xunit.assert",
+    "version": "2.9.3",
+    "hash": "sha256-vHYOde8bd10pOmr7iTAYNtPlqHzsJl4x3t1DDuYdDCA="
+  },
+  {
+    "pname": "xunit.core",
+    "version": "2.9.3",
+    "hash": "sha256-qkVQ8Jw/LZWmxirkPOwiry7bvZn3IuaRzu/sp2H8anw="
+  },
+  {
+    "pname": "xunit.extensibility.core",
+    "version": "2.9.3",
+    "hash": "sha256-mcpVX+m0R7F0ev9CaBnbai9gtu4GVcqijEuRqe89D0g="
+  },
+  {
+    "pname": "xunit.extensibility.execution",
+    "version": "2.9.3",
+    "hash": "sha256-2rxMs2Dt4cAcmOFMwP5Yd3RpP0BnmiL8cXlKysXY0jw="
+  },
+  {
+    "pname": "xunit.runner.console",
+    "version": "2.9.3",
+    "hash": "sha256-2Hdc4VBYPSYrigXTo4DDhRtg0Ad/IgGHftgWaMm1HeM="
+  },
+  {
+    "pname": "xunit.runner.visualstudio",
+    "version": "4.0.1",
+    "hash": "sha256-c9jZppuLQF9rD6JGr+38OvuHBhWJ+XKyUPpDQP9Gn/U="
+  }
+]
diff --git a/pkgs/by-name/mp/mpf-check/package.nix b/pkgs/by-name/mp/mpf-check/package.nix
new file mode 100644
index 000000000000..78df47eee15b
--- /dev/null
+++ b/pkgs/by-name/mp/mpf-check/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "mpf-check";
+  version = "3.11.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "SabreTools";
+    repo = "MPF";
+    tag = finalAttrs.version;
+    hash = "sha256-i+Kq72skWBqCQwtibaBhztuRsJSU1bIwSaTmM8u4ARU=";
+  };
+
+  postPatch = ''
+    substituteInPlace MPF.Frontend/Options.cs \
+      --replace-fail 'CheckForUpdatesOnStartup { get; set; } = true;' 'CheckForUpdatesOnStartup { get; set; } = false;'
+    substituteInPlace MPF.Frontend/Tools/OptionsLoader.cs \
+      --replace-fail '"CheckForUpdatesOnStartup", true)' '"CheckForUpdatesOnStartup", false)'
+  '';
+
+  doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  __darwinAllowLocalNetworking = true;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+
+  dotnetFlags = [
+    "-p:TargetFramework=net10.0"
+    "-p:TreatWarningsAsErrors=false"
+  ];
+
+  # vstest can't bind IPv6 loopback in the darwin sandbox
+  dotnetTestFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--environment"
+    "DOTNET_SYSTEM_NET_DISABLEIPV6=1"
+  ];
+
+  executables = [ "MPF.Check" ];
+  nugetDeps = ./deps.json;
+  projectFile = "MPF.Check/MPF.Check.csproj";
+
+  testProjectFile = [
+    "MPF.ExecutionContexts.Test/MPF.ExecutionContexts.Test.csproj"
+    "MPF.Frontend.Test/MPF.Frontend.Test.csproj"
+    "MPF.Processors.Test/MPF.Processors.Test.csproj"
+  ];
+
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Validator for the output of redumper, Aaru, DiscImageCreator and other dumping programs";
+    homepage = "https://github.com/SabreTools/MPF";
+    changelog = "https://github.com/SabreTools/MPF/blob/${finalAttrs.src.tag}/CHANGELIST.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.unix;
+    mainProgram = "MPF.Check";
+  };
+})
