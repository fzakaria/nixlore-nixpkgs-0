From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] knossosnet: use the project file
Date: Thu, 05 Nov 2026 04:00:04 +0000
Message-ID: <583452.patch.b6196fa312b5@nixpkgs.nixlore.dev>
In-Reply-To: <583452@nixpkgs.nixlore.dev>
References: <583452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583452/commits/b6196fa312b56140dfa982d50a9eb1603b5f2a39
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index ab7e3b667d77..075b2e64bb89 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -23,6 +23,7 @@ buildDotnetModule rec {
   patches = [ ./dotnet-8-upgrade.patch ];
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  projectFile = "Knossos.NET/Knossos.NET.csproj";
   nugetDeps = ./deps.json;
   executables = [ "Knossos.NET" ];
 
