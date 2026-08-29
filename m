From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] assetripper: 1.3.14 -> 2.0.0
Date: Sat, 29 Aug 2026 18:16:36 +0000
Message-ID: <557768.patch.d9f2f7da6152@nixpkgs.nixlore.dev>
In-Reply-To: <557768@nixpkgs.nixlore.dev>
References: <557768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557768/commits/d9f2f7da61524abd86bbe0942ba9df42cd17af84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/assetripper/deps.json   | 192 ++++++++++++------------
 pkgs/by-name/as/assetripper/package.nix |   4 +-
 2 files changed, 98 insertions(+), 98 deletions(-)

diff --git a/pkgs/by-name/as/assetripper/deps.json b/pkgs/by-name/as/assetripper/deps.json
index 63bd98783caa..e4f64444b0ce 100644
--- a/pkgs/by-name/as/assetripper/deps.json
+++ b/pkgs/by-name/as/assetripper/deps.json
@@ -1,23 +1,23 @@
 [
   {
     "pname": "AsmResolver",
-    "version": "6.0.0-beta.5",
-    "hash": "sha256-Cpea7s/yefJggJ41GZGAE20j6RqooXNRSEFeiYknb74="
+    "version": "6.0.1",
+    "hash": "sha256-aGoNF8bI0uWNvtxXcwjx/byeyycDXrOh8+UjOk2ZUsk="
   },
   {
     "pname": "AsmResolver.DotNet",
-    "version": "6.0.0-beta.5",
-    "hash": "sha256-xFzIB9vtfuUUVQm6ZFV86sVjyys4OyaoTbT02mLt5z4="
+    "version": "6.0.1",
+    "hash": "sha256-ez880YT1WaijvuoYYVC9mIgzp7hVu24UbLfitYrRE4I="
   },
   {
     "pname": "AsmResolver.PE",
-    "version": "6.0.0-beta.5",
-    "hash": "sha256-k/LX44btBB4ixKILD2zHuvIpPhGqdAG2d+zXGv+anrc="
+    "version": "6.0.1",
+    "hash": "sha256-vvtiWGtdoS3hgp63/e9ByASQjfER4yG/WW860Lx2WEE="
   },
   {
     "pname": "AsmResolver.PE.File",
-    "version": "6.0.0-beta.5",
-    "hash": "sha256-BPxgoa3CymXWDxds1m8t5j9r/RrJ8ZRwF+DRh4djAq8="
+    "version": "6.0.1",
+    "hash": "sha256-2SfgeazJJrb+3p4qnEQj0l0z1WE1rRpwTrfhV8tujZ8="
   },
   {
     "pname": "AssetRipper.Checksum",
@@ -26,8 +26,13 @@
   },
   {
     "pname": "AssetRipper.CIL",
-    "version": "1.2.2",
-    "hash": "sha256-B0lUX8pgUnMD5QufZ8BWQo+1wDJs3GgqUkAMKh7Cbdk="
+    "version": "1.3.1",
+    "hash": "sha256-0h4vlv/B0NnoMtxMlet4bcuQ1qXHeb+5HOj+5LXacX4="
+  },
+  {
+    "pname": "AssetRipper.CIL",
+    "version": "1.3.2",
+    "hash": "sha256-zddQNiK4ZhFWJEQB5hiKtYnrMQRuoiF0MnAYRwNKuzc="
   },
   {
     "pname": "AssetRipper.Conversions.Crunch",
@@ -46,8 +51,8 @@
   },
   {
     "pname": "AssetRipper.Cpp2IL.Core",
-    "version": "1.0.1",
-    "hash": "sha256-K9+jeW0joMJGP+bC5wt5ru+gAvIPwAEGauFQ6r/MThE="
+    "version": "1.0.9",
+    "hash": "sha256-10cVe27IObBfCd83/zj4LSlgHt1Z6bC99hg49R/W2XA="
   },
   {
     "pname": "AssetRipper.Gee.External.Capstone",
@@ -66,8 +71,8 @@
   },
   {
     "pname": "AssetRipper.ICSharpCode.Decompiler",
-    "version": "10.0.0.8284-preview3",
-    "hash": "sha256-ae4zvCXkE9EgOdKy4LWI89laUtkAaPkdtf4YyQOZ4vA="
+    "version": "11.0.0.9495",
+    "hash": "sha256-fWGodTsG4ZjPw0oj8EoTUA4KGjMgH/upX3w6ytsJBpw="
   },
   {
     "pname": "AssetRipper.IO.Endian",
@@ -76,8 +81,8 @@
   },
   {
     "pname": "AssetRipper.LibCpp2IL",
-    "version": "1.0.1",
-    "hash": "sha256-79mq6iK6fs8fx3CzYWaAtS+2LLqozCRSsLKb6L61Wws="
+    "version": "1.0.9",
+    "hash": "sha256-PYzMsql4FreDqbHCynctTtOrjUkIAEFvPs0mhUkWVKw="
   },
   {
     "pname": "AssetRipper.Mining.PredefinedAssets",
@@ -116,8 +121,8 @@
   },
   {
     "pname": "AssetRipper.SourceGenerated",
-    "version": "1.3.14.2",
-    "hash": "sha256-7FZZbYV8ImJkgKLqWplWiZNzLWNV4FGQxkMuBovUzLE="
+    "version": "1.4.0",
+    "hash": "sha256-bK2KoxQcZQx5E+MJuFHx+vlqpzkgVPn1bq3C9mwNNLk="
   },
   {
     "pname": "AssetRipper.Text.Html",
@@ -131,13 +136,18 @@
   },
   {
     "pname": "AssetRipper.TextureDecoder",
-    "version": "2.6.1",
-    "hash": "sha256-m7X0ozt3x8I3ivS8dHRY24IdjF16KaYPcSnse8Ev9Cs="
+    "version": "2.6.3",
+    "hash": "sha256-bnkSsjl507oi8HYg21SoaZ0vMTderEPc0Pf4wGtVSYA="
   },
   {
     "pname": "AssetRipper.Tpk",
-    "version": "1.2.0",
-    "hash": "sha256-J1JfyN05hZCGirp650MPzQRRnb8Mk/TELIkbsqmuwV8="
+    "version": "2.0.0",
+    "hash": "sha256-+ETyqhsIH6UoSogt81xsgShvKoj/Tfom3DEuYh65Hl4="
+  },
+  {
+    "pname": "Basic.Reference.Assemblies.Net100",
+    "version": "1.8.11",
+    "hash": "sha256-G7OgCSLEYwdbDIeqGtHc66f7vFoGGzNeDPW3KoyNFLc="
   },
   {
     "pname": "Disarm",
@@ -160,6 +170,11 @@
     "version": "1.1.0",
     "hash": "sha256-WUBDXlrTDb2KbhoFFGSab6tqr+SL6wv5yamZ35PXD/k="
   },
+  {
+    "pname": "IsExternalInit",
+    "version": "1.0.3",
+    "hash": "sha256-UfyGrj+hAfsvS/R7tlugTToD//ax9Fy0CameinRn1AU="
+  },
   {
     "pname": "K4os.Compression.LZ4",
     "version": "1.3.8",
@@ -167,18 +182,18 @@
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.7",
-    "hash": "sha256-WlAW49otxYzgrmuqHewUoBsjDcAZwhNz5WVbCT4EiIA="
+    "version": "10.0.11",
+    "hash": "sha256-RwBH8PntKXwmHFtitnqTTmry1C8hLT+vlDCAjSC0PxQ="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "10.0.7",
-    "hash": "sha256-8K0bmY/vRqUklylaiqmUpgm3ys5s25w83cCw18sn4Gc="
+    "version": "10.0.11",
+    "hash": "sha256-6+uy6Zu0BHFuj7ay6HOJBbHDm6k/tMAQrSrJTDf0Cus="
   },
   {
     "pname": "Microsoft.Bcl.Memory",
-    "version": "10.0.7",
-    "hash": "sha256-b/NxUzH+Ut3OIAgY0wYlp5jnE5baHr25uYzofJpe+Zo="
+    "version": "10.0.11",
+    "hash": "sha256-xghn3q418dlIX3WrJULoib1icUY1vHRaBJafzXqjV5U="
   },
   {
     "pname": "Microsoft.Bcl.Memory",
@@ -187,18 +202,28 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "5.3.0",
-    "hash": "sha256-eUjU7MDekcbDQxUButcWK7siHx6HmrgdDMLnpGYRVLM="
+    "version": "3.3.4",
+    "hash": "sha256-qDzTfZBSCvAUu9gzq2k+LOvh6/eRvJ9++VCNck/ZpnE="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "5.6.0",
+    "hash": "sha256-LrNc8k+P71XB8Wfb0RCDd35Vw/V0xR6l1KcSYZmtEz8="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "5.3.0",
-    "hash": "sha256-O5RVbqAWXL2FcCNtn+dPAVJ/5aiaxc8nQWojJSsx61w="
+    "version": "4.11.0",
+    "hash": "sha256-cX/xgM0VmS+Bsu63KZk2ofjFOOy1mzI+CCVEY6kI+Qk="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Common",
+    "version": "5.6.0",
+    "hash": "sha256-Q+34cKCUHLMUdigLSuCunqcpAzagynq7O6LJ09EPu6g="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "5.3.0",
-    "hash": "sha256-A3jxlZEyfgEn9unhoQqbOsA0wd/mA8aak6dRlu5mHIU="
+    "version": "5.6.0",
+    "hash": "sha256-nrzGZk9oLuCEvhDT+IS+XBVOuHVrwL8RGj0rZFP4SRo="
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
@@ -212,18 +237,13 @@
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.0.0",
-    "hash": "sha256-8eiM3Mx4Hx1etx52RlczoHG2z9XIpWgu2LQtWSt086k="
+    "version": "2.10.0",
+    "hash": "sha256-KwtVfSU5WtQFXV+y3Pt5uDEIMG2JRnMeVE5Q5MF4TwY="
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.4.1",
-    "hash": "sha256-DXdbXq5Gpg3MJVBM0C8uF6mcLczVJAUFp6LAdFojgPs="
-  },
-  {
-    "pname": "Microsoft.OpenApi",
-    "version": "2.6.1",
-    "hash": "sha256-cRA2net+NnfJUde1i3NRGvOxT8ycXq9+W+eerXKCapc="
+    "version": "2.7.5",
+    "hash": "sha256-oYeR/8toy23G+YbVWfJUdMHPKdbfaYU2+0sQ9TIX0yA="
   },
   {
     "pname": "NAudio.Core",
@@ -237,8 +257,8 @@
   },
   {
     "pname": "NAudio.Core",
-    "version": "2.3.0",
-    "hash": "sha256-KUDC2+q+dzZCRUkifePSfxAQCFi+VpIKsSDkYht/Mgw="
+    "version": "3.0.1",
+    "hash": "sha256-CbXHdpiIXc+Pw6Sp7a9h0rOCotLRfbnLjKjzgRF66HA="
   },
   {
     "pname": "NAudio.Vorbis",
@@ -277,23 +297,23 @@
   },
   {
     "pname": "PolySharp",
-    "version": "1.15.0",
-    "hash": "sha256-nH/UOZW4X93FUELaDteMvEEWofX4vii4e59jOqx9JTg="
+    "version": "1.16.0",
+    "hash": "sha256-NrbaprmLzKXmGNsc2qY8u96nTwFTpi1K0t6tpYu7wOA="
   },
   {
     "pname": "SharpCompress",
-    "version": "0.47.3",
-    "hash": "sha256-q33Y/kVPNAWgfBF2Yz8lyUDrcpqkDNYgUjI3l/QSG9w="
+    "version": "0.49.1",
+    "hash": "sha256-o2IpO605TKJ2mJLKnxWBHtCFnFJPnRj6zMQJBCGgNGw="
   },
   {
     "pname": "SharpCompress",
-    "version": "0.47.4",
-    "hash": "sha256-mH0R+al2GUomIYkieYudTmF1mAnIUiifQPTp13eUFg8="
+    "version": "0.50.4",
+    "hash": "sha256-BFrEiG6q1U/LDpeFzaMSF45xQFefpL69PlI4RWzilws="
   },
   {
     "pname": "SourceGenerator.Foundations",
-    "version": "2.0.14",
-    "hash": "sha256-pZE20186wQ1eFGg6036Xm1hE3/09FIboEDkqLcCvqhw="
+    "version": "2.0.16",
+    "hash": "sha256-OxZHeg1QZ3bOroeEb87aeKeo8hC1ICfXmU0ktnIjpwA="
   },
   {
     "pname": "StbImageWriteSharp",
@@ -302,28 +322,23 @@
   },
   {
     "pname": "Swashbuckle.AspNetCore",
-    "version": "10.1.7",
-    "hash": "sha256-6NUOoTHcPdJAtrlMVkmgKs/sxuwV1Q78QzG+tt4j4wo="
+    "version": "10.2.3",
+    "hash": "sha256-AztrzyU6LVUsEMaWegzdPksGisUh+wXsI02U1LOov9M="
   },
   {
     "pname": "Swashbuckle.AspNetCore.Swagger",
-    "version": "10.1.7",
-    "hash": "sha256-jRCchEG4ESpuYtbzMDGtKkR9BkLO4Ac3PQwSmu8B6m8="
+    "version": "10.2.3",
+    "hash": "sha256-dTqnBh1DI/K3oSngYOMrXPmXDxMQPjCAMEQTOBcaKKs="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerGen",
-    "version": "10.1.7",
-    "hash": "sha256-+6xUOc4EJS7KXQySb2wH2FF9yGM5rgzvlJz45QQyXBw="
+    "version": "10.2.3",
+    "hash": "sha256-6qF5z995SAqq0AkwSI4mK70Boww08amhW/YTOmUuLh8="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerUI",
-    "version": "10.1.7",
-    "hash": "sha256-5JYW0MKQ0ePdMHHZrDDaWuj7BX0pvA7NT/K6M49TFm4="
-  },
-  {
-    "pname": "System.Buffers",
-    "version": "4.6.0",
-    "hash": "sha256-c2QlgFB16IlfBms5YLsTCFQ/QeKoS6ph1a9mdRkq/Jc="
+    "version": "10.2.3",
+    "hash": "sha256-7LJcUhAdEGhZ6CXIfjA1kDj+pZs3U6dgDTvX5KoXdIY="
   },
   {
     "pname": "System.Buffers",
@@ -332,8 +347,8 @@
   },
   {
     "pname": "System.Collections.Immutable",
-    "version": "9.0.0",
-    "hash": "sha256-+6q5VMeoc5bm4WFsoV6nBXA9dV5pa/O4yW+gOdi8yac="
+    "version": "10.0.1",
+    "hash": "sha256-ODbNYiCAQHHvlEnKHqyBRDfR/g7Lh2LfSQ/Zb4fNSeg="
   },
   {
     "pname": "System.IO.Hashing",
@@ -342,19 +357,14 @@
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "10.0.7",
-    "hash": "sha256-/xWNrU7ZXdaewiV0YgSestYG+eWCiP13Zx42w3GMzRQ="
+    "version": "10.0.11",
+    "hash": "sha256-2gBbActq+Wfeng8uTBFHek/GEdjpBx0+1X/cJeLI80s="
   },
   {
     "pname": "System.Memory",
     "version": "4.5.5",
     "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
   },
-  {
-    "pname": "System.Memory",
-    "version": "4.6.0",
-    "hash": "sha256-OhAEKzUM6eEaH99DcGaMz2pFLG/q/N4KVWqqiBYUOFo="
-  },
   {
     "pname": "System.Memory",
     "version": "4.6.3",
@@ -371,9 +381,9 @@
     "hash": "sha256-rrKU6WIkn5ZIg5oWUjhRDVvmDsATYaNrOg1FUEfSva8="
   },
   {
-    "pname": "System.Numerics.Vectors",
-    "version": "4.6.0",
-    "hash": "sha256-fKS3uWQ2HmR69vNhDHqPLYNOt3qpjiWQOXZDHvRE1HU="
+    "pname": "System.Numerics.Tensors",
+    "version": "9.0.0",
+    "hash": "sha256-t1AkPDYAKmKyixrF0/vChK00C6FJTMNqyhEGEaCx+Vk="
   },
   {
     "pname": "System.Numerics.Vectors",
@@ -382,19 +392,14 @@
   },
   {
     "pname": "System.Reflection.Metadata",
-    "version": "9.0.0",
-    "hash": "sha256-avEWbcCh7XgpsSesnR3/SgxWi/6C5OxjR89Jf/SfRjQ="
+    "version": "10.0.1",
+    "hash": "sha256-xjAyoQOjVuQUXSop9Uz7/lBHk5b7iukDriEpMpOQFTg="
   },
   {
     "pname": "System.Runtime.CompilerServices.Unsafe",
     "version": "6.0.0",
     "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
   },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.1.0",
-    "hash": "sha256-NyqqpRcHumzSxpsgRDguD5SGwdUNHBbo0OOdzLTIzCU="
-  },
   {
     "pname": "System.Runtime.CompilerServices.Unsafe",
     "version": "6.1.2",
@@ -407,18 +412,13 @@
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "10.0.7",
-    "hash": "sha256-6bj4zekpls9T1yPAqlK6oMeoCfl7rabEiy5vDqmOlGI="
+    "version": "10.0.11",
+    "hash": "sha256-T19fI5f3CZRtLVWTxV2kl66dGPn+Dzg0iqfwyZlcm7Y="
   },
   {
     "pname": "System.Text.Json",
-    "version": "10.0.7",
-    "hash": "sha256-QBcrNSbTpvMuNEYYCSP9E+i1CXbglJKpS9kVgeDlIsQ="
-  },
-  {
-    "pname": "System.Threading.Tasks.Extensions",
-    "version": "4.6.0",
-    "hash": "sha256-OwIB0dpcdnyfvTUUj6gQfKW2XF2pWsQhykwM1HNCHqY="
+    "version": "10.0.11",
+    "hash": "sha256-bOJ+B/ziXHw+Vy8i8ggk+HkG6zjuUqg/SoetkOopbrw="
   },
   {
     "pname": "System.Threading.Tasks.Extensions",
@@ -432,7 +432,7 @@
   },
   {
     "pname": "ZstdSharp.Port",
-    "version": "0.8.7",
-    "hash": "sha256-WsuDTZOv3TgiE8NV/TXbKRMHBsZKgWB8iDdKKr9OvAo="
+    "version": "0.8.8",
+    "hash": "sha256-9nlxkt7r9FNfBgHCJz51DaDAIGLjCj5KPEARuawiQDo="
   }
 ]
diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
index 2f773727e44b..446319cac7f3 100644
--- a/pkgs/by-name/as/assetripper/package.nix
+++ b/pkgs/by-name/as/assetripper/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "assetripper";
-  version = "1.3.14";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "AssetRipper";
     repo = "AssetRipper";
     tag = finalAttrs.version;
-    hash = "sha256-bRz+kvDSPxyt8CNn6sszEcMIxgNNv4FQRFO7zFglPkU=";
+    hash = "sha256-8IYbpR94lgan3DSSywy/Q5PlbeH4z6fHrH2IWxcFnNs=";
   };
 
   buildInputs = [
