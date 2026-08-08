From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-fonts: 3.4.0 -> 3.5.0
Date: Sat, 08 Aug 2026 21:33:00 +0000
Message-ID: <550612.patch.5b8edf74024e@nixpkgs.nixlore.dev>
In-Reply-To: <550612@nixpkgs.nixlore.dev>
References: <550612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550612/commits/5b8edf74024e197623f26635c2c6645cb93c95f5
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ryanoasis/nerd-fonts/compare/refs/tags/v3.4.0...v3.5.0
Changelog: https://github.com/ryanoasis/nerd-fonts/releases/tag/v3.5.0
---
 .../fonts/nerd-fonts/manifests/checksums.json | 142 +++++++++---------
 .../fonts/nerd-fonts/manifests/fonts.json     |  58 ++++---
 .../fonts/nerd-fonts/manifests/release.json   |   2 +-
 3 files changed, 110 insertions(+), 92 deletions(-)

diff --git a/pkgs/data/fonts/nerd-fonts/manifests/checksums.json b/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
index 9f56ba534988..761f565cc255 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/checksums.json
@@ -1,72 +1,74 @@
 {
-  "0xProto.tar.xz": "effaa4c257c1f25e6d2d50679e9b845eab36b346dea9ee26f4405da1a21e6428",
-  "3270.tar.xz": "6d9dd76987968e8a0b30d3ae4d18b8139d6ddf6cd53409272dbc596654ea38b1",
-  "AdwaitaMono.tar.xz": "39b7598b2ec30111d1ace82b274809e5d0930e241683c1c91f5b4c7e64a975cf",
-  "Agave.tar.xz": "fe4879b0cff2d33d7fb08d1c8ba4e0cad9f44843644fe284fda1e89addf9c4ab",
-  "AnonymousPro.tar.xz": "7ebace54eda35943062eaad9dd4f16de24390b672f31bff45475b82acb1955c0",
-  "Arimo.tar.xz": "006464de19502bd49a72265058811665b62b823509bbbd2e7181ba87046b6b08",
-  "AtkinsonHyperlegibleMono.tar.xz": "8643ab571f547c6af0352a08e617ba7303965b2882ab9f36d61e8d4680761a59",
-  "AurulentSansMono.tar.xz": "a0d642ace8f9d616a9c9cbbe46e188c60ddf7486b0cf2685a3558e06aba2c284",
-  "BigBlueTerminal.tar.xz": "9df627ec74a21f4da8df4821dba85cabcc452f95b636e8802eeaa2e6f3129e13",
-  "BitstreamVeraSansMono.tar.xz": "59162ab2d67d39827e497beda03fbe6327d3535d2ee3b1dd7050fdeafe1f9c36",
-  "CascadiaCode.tar.xz": "804b3d311665a059140466fe142cc76cf14ef0695b7c4d3a174f7f8fba46b6e3",
-  "CascadiaMono.tar.xz": "7c22db8c8460ef62abffbb6d5c7b212507de0798a4a762fa2a005a8bc4c90fc6",
-  "CodeNewRoman.tar.xz": "2db8def7863ea49b6ef69f353988d7e0f73a8646722e5946932740d76eb46b25",
-  "ComicShannsMono.tar.xz": "23d90d18dae663b7d0dcdb4edd2f5087eecb40b00f046a1f46a9abf3ecb47651",
-  "CommitMono.tar.xz": "44cdabae7708de3548fdd78ed59cdbb1fedbca18e16644047ed4a23623a530ca",
-  "Cousine.tar.xz": "63bc50fc2b88897096626cf9e835d4237ee0052f9bfd902dc1f5304c693c32e6",
-  "D2Coding.tar.xz": "5b4e8c53599ee79067a4439bfbf31bb3f1b40e93ac6493f718b48feaf972173d",
-  "DaddyTimeMono.tar.xz": "854c8cbf59e1fcc48f114408d93f63cad70c6ba8eefad5bf3071bd9dd8ef48f8",
-  "DejaVuSansMono.tar.xz": "0e58ff9c1f9378922b7f324fdba953929d88d61b36aedd80ee43964567b226cc",
-  "DepartureMono.tar.xz": "f099f71bc240fb59ffeaba50d26206b32df7e54051e49d6837a1702e4d3b4f3f",
-  "DroidSansMono.tar.xz": "43ad0a4e238ad078300d0aa2ebca5f7aaf6ff2cdb25c5cfe8191b79aab7d0af2",
-  "EnvyCodeR.tar.xz": "b631d34ab3e3e26aba7169b382d573d82bc6647d3ddae67e9ce28481f64715e7",
-  "FantasqueSansMono.tar.xz": "462b5490475fb8560dded4eb6cdd9cfd0049b800acee329094def095557d0ffd",
-  "FiraCode.tar.xz": "d83fb093e0e05a531cd6f19886a6ceb884a4fa5ea3b53cf099fc1f30c5b3e47d",
-  "FiraMono.tar.xz": "2e4adc97fefdfa2ad70a6e6e79bc0418acd401a305bcb5fcd848a84e03e35a74",
-  "GeistMono.tar.xz": "43ef3d73cadddea5be746e20c9f27fbaa59ceb106b8b26f7245ba2de2e46b1f6",
-  "Go-Mono.tar.xz": "81c879e6a86dd6e6cb94d7a73322bf39f06b3294a727effb5a5bb5c7f9274fd6",
-  "Gohu.tar.xz": "458b08f1216c18a46fc3e00701d6d171a4d536192b0885c041d8cc1befb6b44d",
-  "Hack.tar.xz": "1d00a1435638084174516975840854368a45ac30bb0bad2c0c49db713b5925f0",
-  "Hasklig.tar.xz": "e82418895a7036158baf9a425faea7de1fe332267b218341eec44c6b5071d1ad",
-  "HeavyData.tar.xz": "ed0d49911ae0caa1d625ae64832b49b4c94e90fa2ec0b1e5e7df440ccb28698b",
-  "Hermit.tar.xz": "206ae23c386dcb84a2dfaca678af36123fbaff1fb402326021973485018467f3",
-  "IBMPlexMono.tar.xz": "95e6ecaa5dfb9a96f27a6b6edc7be396fb6df30bc311a6f7e15cad56a30051c2",
-  "Inconsolata.tar.xz": "47df94d3826a9f3e94b4c596a78f5baaddfb27f25bdb7906c5cf65caf8962eb2",
-  "InconsolataGo.tar.xz": "0407ab5ddd9f6a9af5f178d5fa1732cbf8275c4fe6e03793adbe48bfd6c04884",
-  "InconsolataLGC.tar.xz": "59b5961b83f0fd64ef579099ca0209dd706d5025feac813c80fcc2d0648d717f",
-  "IntelOneMono.tar.xz": "9d55174210a512c6c9d0601532033d05d9e8817c760cb9ccca3c6c9c4ff6d7c1",
-  "Iosevka.tar.xz": "213ee24cda99ca84d0a8326de133e7e8b2baf9ba23659ce829f589f771d357d2",
-  "IosevkaTerm.tar.xz": "cad9da572d25e3413f7a15a319d2f3c9e7e915ee016baa99e0d88fc08cf5b781",
-  "IosevkaTermSlab.tar.xz": "8990ca82b481a02734cb96f46db789716735ca8f6c4bf89d800899a593a1f0ca",
-  "JetBrainsMono.tar.xz": "ef552a3e638f25125c6ad4c51176a6adcdce295ab1d2ffacf0db060caf8c1582",
-  "Lekton.tar.xz": "2a7fa12bf2b376307c9ca2501227b0d91dcae25c453ec095e5f768a2ca5b6fe9",
-  "LiberationMono.tar.xz": "64a9519dd6b75179a9363f9c8a0cefe2984ec8578394ced66e9d0fffd2be922f",
-  "Lilex.tar.xz": "1d011e82a59aec26bff5564ca90a8e51636364e5b7f79417708aa2c846c633b3",
-  "MPlus.tar.xz": "9c03e388d0ff2e0bc28be9bf6ab95f1e0260c5828b3159b18867a9e7a1f17f7b",
-  "MartianMono.tar.xz": "e12f5ca02756268e794d06d9cb2ada93d021ec915f5a43ec2cd77355022f3624",
-  "Meslo.tar.xz": "a57936d96aefb5cfff0660f3294210ee04705529af6cf811e2274b0923a03939",
-  "Monaspace.tar.xz": "5fdb97828e1a23fd28ea5ed0e7d15cdebb77ef079aaa48b93f1526764b40ef8c",
-  "Monofur.tar.xz": "539dc64f089b189c5f14ee60df6368742cc63ccc3be753bd3c8bfba7632fe068",
-  "Monoid.tar.xz": "5c6efd6fe2f2856d5294748dc751770d1c8889665f42687a0ac8f1b3a86a3299",
-  "Mononoki.tar.xz": "5c9b3035d45aabfe1fb3ce5e3028130043398cecc1409b20fe8273692192726e",
-  "NerdFontsSymbolsOnly.tar.xz": "7f8c090da3b0eaa7108646bf34cbbb6ed13d5358a72460522108b06c7ecd716a",
-  "Noto.tar.xz": "e28b31609d17fc50bdf9e6730c947a61b0e474af726c2c044c39bc78fcd9bfde",
-  "OpenDyslexic.tar.xz": "2155e95e9c7b12d785dc589033290a8caff07c11cf1697ec3ad0bda37e3b0433",
-  "Overpass.tar.xz": "4d6d7e8b91840bb2b18bc7ac427f979183e68b6b061db58b4139ad5679bdc36f",
-  "ProFont.tar.xz": "c6d595ac9f7e0d6ac87c4c57e26c7515c544e8e5ac553c5a215394d12b201a8f",
-  "ProggyClean.tar.xz": "910c51cb06ff3233daee1d045e606ed77c290ea25dd1a54378e0517601f4785c",
-  "Recursive.tar.xz": "a047ac2e724c1614ef4350af83f35cd1d044d8d20e6477c319172b860b19329a",
-  "RobotoMono.tar.xz": "4bc63bf0105c664e466e62cb2fd1c143b310877de93dc35b3b5d48e0e4cb6702",
-  "ShareTechMono.tar.xz": "11bb01a73894f932a3702551245aa0c57d121ebf59dd293fac5ceac81af822d1",
-  "SourceCodePro.tar.xz": "d52d97b66c4c5d6d9d99c88df55148faf39738f244485026f22f8e47407744f4",
-  "SpaceMono.tar.xz": "d159c6f13291723f1821d1064a7d3e0933d96297d55bab27d76861472af68111",
-  "Terminus.tar.xz": "e857b18a99701528f873275b6012792caf6e30c34c512ee92cda51520140054f",
-  "Tinos.tar.xz": "c54f03f38fbf897f34235bc5989500361251f61220cf63afedd730edd221714e",
-  "Ubuntu.tar.xz": "534bf0ffb311a993fd23666a7f3e4f4a0cfc0662abfa8b81594705cceefb69e3",
-  "UbuntuMono.tar.xz": "a13cf890ef10517c59e812ced167245f2db47d37d2b03c9fb43ddef023a3e776",
-  "UbuntuSans.tar.xz": "0a399b03565c577ae2da9f8362e6276b0adb13bac288e49fec085c517243e27b",
-  "VictorMono.tar.xz": "67bb8c729aedbe2e0258435c78e52bb1753618a1d3d7c0c94e6f1c47763a56a9",
-  "ZedMono.tar.xz": "7dfff6bb0e45143c33703c3fdf3ff77b00f3617fef29671c7ff6af166dcf31a0",
-  "iA-Writer.tar.xz": "0156f309d942d9066a83005dd42588719a1755fb78e345e5f22ff582da46211b"
+  "0xProto.tar.xz": "b6cd12d383255548292c12fc3f8b03e197407d8299393fb27e351aba42224965",
+  "3270.tar.xz": "41999d601d1fa41bc57c3e7e6050a137265d0f2d5770cf6218e4a2577df47ed3",
+  "AdwaitaMono.tar.xz": "0c50b1ec676232a0c357419c5ba55bf1bba886da66de77b4d028794f0922cd44",
+  "Agave.tar.xz": "bc0f26d74c6b0c9d70f8b089fec29721979378f8d8e10ca751351ea4e4a72747",
+  "AnnotationMono.tar.xz": "da61c4a57ab7270029aaa77441ee9e98367c6e1a0a32655e3b2fb170f5778378",
+  "AnonymousPro.tar.xz": "48fe768a075cd4bb8bcdfaa76a1e769d3224ad851b766848562af03a2b4e359d",
+  "Arimo.tar.xz": "9fdf073a946ebc4be1e122765fcd87c1e45951832f12100c8bba99bc7a4e1a63",
+  "AtkinsonHyperlegibleMono.tar.xz": "7a5e0110d25390b07082cd0361794c92c7afebd7e41427778ede62aecce5650f",
+  "AurulentSansMono.tar.xz": "b2e8e343eba89f9a919abc4d4ea412d3aca0b4a0b333a1ec9ee223684c7d62d3",
+  "BigBlueTerminal.tar.xz": "74ee813120bcd0836bfc460a27c93013d9ae14f85d154b9f441056ce9bbba415",
+  "BitstreamVeraSansMono.tar.xz": "56a9e35ede51a8b2f2ce0ab1754f35fabd48516f20de376055510e92ee6fd0c9",
+  "CascadiaCode.tar.xz": "f30f67f203f9da78df857ebe558321bdfd8fc313662c72fd9e9fef9d4f4c96e7",
+  "CascadiaMono.tar.xz": "f5a9cdde3d984c127b4ceb67c8bf5183064eb257549f7c929f3ea0c95d7f354d",
+  "CodeNewRoman.tar.xz": "e91d9b8c6218892dff79ed93befdc2d0fcac8d33fbc20d22f933b9401332ccb4",
+  "ComicShannsMono.tar.xz": "3c6550fe0b3877ea9ca27484af0c74e10aea73d155a9dc3250f11ff3dd4601cd",
+  "CommitMono.tar.xz": "35f8b7fb2279f790201433e71395e9225c2ef70a184eef75de8dbe53ea389239",
+  "Cousine.tar.xz": "23cd2c9de4b88c14da09b5560b2c9679f9892ea41b334a46c16fe7dc1b0620c1",
+  "D2Coding.tar.xz": "c1d4e7cbee20b9e55d2481762bbb8413124fda224cee26863b805fe2f863aaec",
+  "DaddyTimeMono.tar.xz": "7e029c49d6dabac0c64d80dae16eb3a0d8af79d709fa4c19ea63e4079403cf10",
+  "DejaVuSansMono.tar.xz": "ac98553484087191417a8f19325be99e6e6f6bb9abb19de9c9fe0fc5f97cead7",
+  "DepartureMono.tar.xz": "8c2cd61483ea1f63206fa4b63cb8b6e899ba9a9cbcad4fd7d573e4d781fa01ac",
+  "DroidSansMono.tar.xz": "47f928fa3a3931462546316332ef05c1d9953e24afa86d0841ecf3d18ee06c77",
+  "EnvyCodeR.tar.xz": "d077fa8752484fd4240d7504b4ac97f30003e205d894f5528d804c4aa4b764c7",
+  "FantasqueSansMono.tar.xz": "8fcf1584ffdeb31e4dd1801ababe5aa50ab7a975a72e7d0c692de2855213ec2b",
+  "FiraCode.tar.xz": "32226dc81bb30ea421cdc49ba2134b93c2b43096992c829504a3004d2537420d",
+  "FiraMono.tar.xz": "d66833973f8331b7f8bfbf0cb1708765b86e1fe7fbe398c1c54f42f824969cc2",
+  "GeistMono.tar.xz": "f964b9760e1a6aed98578979efaefadc40c2c7031bc4c90a65d14b4e26e15dcd",
+  "Go-Mono.tar.xz": "df35a387d47558fd2fe2fb67779077721f841babaf4849aaa9e6df36c870310c",
+  "Gohu.tar.xz": "82691235b83c2224b4f5b04fe6cc546bece8f2c4b2224688c93e4988a502ce5c",
+  "GoogleSansCode.tar.xz": "5a7453ead50c7f21193dc7d67a663912432a63ac7d2b419e94d2513f1a925431",
+  "Hack.tar.xz": "49a620c7d33c49dad17717a26de9d9ad40562329395faab0532f1545318a4714",
+  "Hasklig.tar.xz": "0aecbe5f5422798e6d70463ec978f192562f4cf62eb991ee2320da660c31a86d",
+  "HeavyData.tar.xz": "7529d1bafdff0c9d5105cb9e2982c7f83e93f52053accc881460c69930c1507b",
+  "Hermit.tar.xz": "a0d09a75096117f9fecfbd248499c9be37d56fb45f51446eb656ddc64f1fdae8",
+  "IBMPlexMono.tar.xz": "cdc1184dcab10037790148c99b0e7906c68aa89a1245560567ae16001a0c5b20",
+  "Inconsolata.tar.xz": "dc4a72c9da3e92ef7fbf288640ee0d59aac5f3984cf601b6bb1ad6b7ea496b30",
+  "InconsolataGo.tar.xz": "fee026067395d636a96afe5132e92e9425bac92643906c6b7e9a63ed187dbeea",
+  "InconsolataLGC.tar.xz": "989f6bd8907e5316fab8cecaa730d843495f6a181cc8ef638e5caab6df1c6f73",
+  "IntelOneMono.tar.xz": "f423d8109943b7a9e7155bb8ce049ab6956851001b402dba22144edfdefafe20",
+  "Iosevka.tar.xz": "b43fcd131673852bf9fbcca4a553455c8d14c161eda4fc78b52fafb3ed73cf4a",
+  "IosevkaTerm.tar.xz": "27027f7c31866b9d96edfdcf15b72fec19ede01ec29f03861c292c0df21a20bb",
+  "IosevkaTermSlab.tar.xz": "9f358f1cdf759b10a84a19f19703cd06c34ac9c24fc2448704943417b357c25d",
+  "JetBrainsMono.tar.xz": "0227b220360a6f819b9ead92343e8112b34733054782561af50cfba1e8afab63",
+  "Lekton.tar.xz": "59a333d4e68ae9c1f97c387ae9b7fda4bf48ba2d17c837dd1b143644f3cca365",
+  "LiberationMono.tar.xz": "44bd4028f524910af4206af32df981d57c8d8b1b883a1f7f0b02dd880174d9e1",
+  "Lilex.tar.xz": "d1344023201efb42a9d856279480448dd515786b9e61add02977150858268c6a",
+  "MPlus.tar.xz": "d29113599e7db96ada593ab7ac6701d235706da063c0c69de654bdeab930108a",
+  "MartianMono.tar.xz": "0c3b003f5f61e8ad685e34994eb4b219c68f4d797d337933c66c01813786c9cf",
+  "Meslo.tar.xz": "24cfe8148aeb600891f1d81180e77ecc967a814cde75dc7e63ec5bc2b0ab3eef",
+  "Monaspace.tar.xz": "bc34fd1998deee7105573e4604ca3fc3d568c1549fc6035c53981eba4160c0dc",
+  "Monofur.tar.xz": "1a0b9ba4a504f6a6547069938b9deb8c2a2e8dbf0704102a2e5c3248cf2d28ed",
+  "Monoid.tar.xz": "3e1f449f091eed114a8f85f3cf4ba4d445a4071081323a3b63c1abcf47a2ae58",
+  "Mononoki.tar.xz": "52a7c186e161a818232d9ad2f50bcbaea3fb4d6e7c844f2aa16b756a7e762e46",
+  "NerdFontsSymbolsOnly.tar.xz": "b7ef2283462b435f1fe91d729dc412d5dbe34269dd2c7f4e1d803e4105c8d883",
+  "Noto.tar.xz": "4d81167a7000592d7c667c4ff05169c306d134d47f5b115c60655b1fc574fae9",
+  "OpenDyslexic.tar.xz": "6495efd107d4a9e5c1158c2db5ad65b3973fb8c6f78044990e20c6f78e26b0e2",
+  "Overpass.tar.xz": "687e60db0a4d27cc111070d7b6aff2ed919e129f25e8789709d76f60ab627059",
+  "ProFont.tar.xz": "fa30a93281b412176af699b231b6dadf6313835bb9ea986bf977d04676afe07f",
+  "ProggyClean.tar.xz": "4d94d11f6471747f76bddc78ec3d877edf50e96e5700a23284b436361e0380af",
+  "Recursive.tar.xz": "e3ed0f6107bcfc1bf8599f2d54e97978e01050982b36533f2ed880567672df31",
+  "RobotoMono.tar.xz": "8cae18d31d25293099d8429de177fc1f1ccaae7a694836304990b4dd20fc27ab",
+  "ShareTechMono.tar.xz": "5a5a88e17324ff1e2e39983f938439b9297887ae66a9710547b8065c9132b8b1",
+  "SourceCodePro.tar.xz": "876deff02b4f21c4ba02da1dbf2c384e1d6113326ea777e7537d2a54029da3e6",
+  "SpaceMono.tar.xz": "19695ebda56e17762a08e50de3fb6a1ee03a9b7658abe37e7ff33f0a9862e845",
+  "Terminus.tar.xz": "7d9478d61b65f9c91aabf8349b5fe17693f464b0845fcc571fbb1312e711f5ae",
+  "Tinos.tar.xz": "277ce05aba5482769a4568a2a0dc8b6a6acbb619ed97ea0d91617eabbdad7111",
+  "Ubuntu.tar.xz": "558f2b2eafb0954a54e73e04b8c3c9ca014fecd5583a2ccdfc1fc401c58d25c1",
+  "UbuntuMono.tar.xz": "e90f9a753ed4ba6266dbb59c2383885b568985514060917029f90e48606bbd2c",
+  "UbuntuSans.tar.xz": "256b5b22ead7eb3127461a474cab7e5c3b6321cf2d8f0257e606709ef5b57eec",
+  "VictorMono.tar.xz": "37f46ec119b6ea329dabefbc20ce76428d290fe5a12f29f54ff037bdf5803514",
+  "ZedMono.tar.xz": "766faa962afb588e49063d130cb67925fc4f6288fe84925a2b470179650e4718",
+  "iA-Writer.tar.xz": "d7f7440e79881a67f95ff2dc6e914a6e669bcc9393206db79f06671eeac0e4ee"
 }
diff --git a/pkgs/data/fonts/nerd-fonts/manifests/fonts.json b/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
index 46414245819a..578f91baa555 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/fonts.json
@@ -5,7 +5,7 @@
     "folderName": "0xProto",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "0xProto",
-    "version": "2.300"
+    "version": "2.502"
   },
   {
     "caskName": "3270",
@@ -21,15 +21,23 @@
     "folderName": "AdwaitaMono",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "AdwaitaMono",
-    "version": "32.4"
+    "version": "34.1"
   },
   {
     "caskName": "agave",
     "description": "A small, monospace, outline font that is geometrically regular and simple",
     "folderName": "Agave",
-    "licenseId": "MIT",
+    "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "Agave",
-    "version": "37"
+    "version": "38"
+  },
+  {
+    "caskName": "annotationmono",
+    "description": "Idealized handwriting; legibility maximized while retaining hand-written character",
+    "folderName": "AnnotationMono",
+    "licenseId": "OFL-1.1-no-RFN",
+    "patchedName": "AnnotationM",
+    "version": "0.4"
   },
   {
     "caskName": "anonymice",
@@ -43,7 +51,7 @@
     "caskName": "arimo",
     "description": "Metrically similar to Arial, pan-European WGL character set, sans serif",
     "folderName": "Arimo",
-    "licenseId": "Apache-2.0",
+    "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "Arimo",
     "version": "1.33"
   },
@@ -117,7 +125,7 @@
     "folderName": "ComicShannsMono",
     "licenseId": "MIT",
     "patchedName": "ComicShannsMono",
-    "version": "1.3.1"
+    "version": "1.3.2"
   },
   {
     "caskName": "commit-mono",
@@ -131,16 +139,16 @@
     "caskName": "cousine",
     "description": "Similar to Courier New with better readablitiy, dotted zeros",
     "folderName": "Cousine",
-    "licenseId": "Apache-2.0",
+    "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "Cousine",
-    "version": "1.211"
+    "version": "1.241"
   },
   {
     "caskName": "d2coding",
     "description": "A coding font for Koreans. This is the variant with ligatures.",
     "folderName": "D2Coding",
-    "licenseId": "OFL-1.1-no-RFN",
-    "patchedName": "D2CodingLigature",
+    "licenseId": "OFL-1.1-RFN",
+    "patchedName": "D2KodingLigature",
     "version": "1.3.2"
   },
   {
@@ -165,7 +173,7 @@
     "folderName": "DepartureMono",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "DepartureMono",
-    "version": "1.422"
+    "version": "1.500"
   },
   {
     "caskName": "droid-sans-mono",
@@ -213,7 +221,7 @@
     "folderName": "GeistMono",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "GeistMono",
-    "version": "1.401"
+    "version": "1.702"
   },
   {
     "caskName": "go-mono",
@@ -231,6 +239,14 @@
     "patchedName": "GohuFont",
     "version": "2.0"
   },
+  {
+    "caskName": "googlesanscode",
+    "description": "Designed to bring clarity, readability, and a bit of Google's distinctive brand character to code",
+    "folderName": "GoogleSansCode",
+    "licenseId": "OFL-1.1-no-RFN",
+    "patchedName": "GoogleSansCode",
+    "version": "7.001"
+  },
   {
     "caskName": "hack",
     "description": "Dotted zero, short descenders, expands upon work done for Bitstream Vera & DejaVu, legible at common sizes",
@@ -293,7 +309,7 @@
     "folderName": "InconsolataLGC",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "Inconsolata LGC",
-    "version": "1.13"
+    "version": "3.201"
   },
   {
     "caskName": "intone-mono",
@@ -309,7 +325,7 @@
     "folderName": "Iosevka",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "Iosevka",
-    "version": "33.2.1"
+    "version": "34.8.0"
   },
   {
     "caskName": "iosevka-term",
@@ -317,7 +333,7 @@
     "folderName": "IosevkaTerm",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "IosevkaTerm",
-    "version": "33.2.1"
+    "version": "34.8.0"
   },
   {
     "caskName": "iosevka-term-slab",
@@ -325,7 +341,7 @@
     "folderName": "IosevkaTermSlab",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "IosevkaTermSlab",
-    "version": "33.2.1"
+    "version": "34.8.0"
   },
   {
     "caskName": "jetbrains-mono",
@@ -357,7 +373,7 @@
     "folderName": "Lilex",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "Lilex",
-    "version": "2.600"
+    "version": "2.700"
   },
   {
     "caskName": "martian-mono",
@@ -381,7 +397,7 @@
     "folderName": "Monaspace",
     "licenseId": "OFL-1.1-RFN",
     "patchedName": "Monaspice",
-    "version": "1.200"
+    "version": "1.400"
   },
   {
     "caskName": "monofur",
@@ -413,7 +429,7 @@
     "folderName": "MPlus",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "M+",
-    "version": "1.007"
+    "version": "1.100"
   },
   {
     "caskName": "noto",
@@ -493,7 +509,7 @@
     "folderName": "SpaceMono",
     "licenseId": "OFL-1.1-no-RFN",
     "patchedName": "SpaceMono",
-    "version": "1.001"
+    "version": "1.003"
   },
   {
     "caskName": "symbols-only",
@@ -541,7 +557,7 @@
     "folderName": "UbuntuSans",
     "licenseId": "LicenseRef-UbuntuFont",
     "patchedName": "UbuntuSans",
-    "version": "1.006"
+    "version": "1.006 / 1.100"
   },
   {
     "caskName": "victor-mono",
diff --git a/pkgs/data/fonts/nerd-fonts/manifests/release.json b/pkgs/data/fonts/nerd-fonts/manifests/release.json
index 678e97731ded..877c7a538e10 100644
--- a/pkgs/data/fonts/nerd-fonts/manifests/release.json
+++ b/pkgs/data/fonts/nerd-fonts/manifests/release.json
@@ -1,3 +1,3 @@
 {
-  "tag_name": "v3.4.0"
+  "tag_name": "v3.5.0"
 }
