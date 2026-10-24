From: "Faeiz Mahrus" <faeizmahrus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] noto-fonts: ship fontconfig configuration files
Date: Sat, 24 Oct 2026 19:25:52 +0000
Message-ID: <578451.patch.ee09a39b95c6@nixpkgs.nixlore.dev>
In-Reply-To: <578451@nixpkgs.nixlore.dev>
References: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451/commits/ee09a39b95c6724336573a060e002d158d602d3a
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity
---
 .../conf.d/56-noto-naskh-arabic.conf          |  31 ++
 .../conf.d/56-noto-sans-arabic.conf           |  27 ++
 .../conf.d/56-noto-sans-georgian.conf         |  33 ++
 .../noto-fonts/conf.d/56-noto-sans-mono.conf  |  19 ++
 .../no/noto-fonts/conf.d/56-noto-sans.conf    |  19 ++
 .../conf.d/56-noto-serif-georgian.conf        |  22 ++
 .../no/noto-fonts/conf.d/56-noto-serif.conf   |  19 ++
 .../conf.d/58-noto-fangsong-kss-rotated.conf  |  19 ++
 .../conf.d/58-noto-fangsong-kss-vertical.conf |  19 ++
 .../conf.d/58-noto-kufi-arabic.conf           |  19 ++
 .../no/noto-fonts/conf.d/58-noto-music.conf   |  19 ++
 .../conf.d/58-noto-sans-adlam-unjoined.conf   |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-adlam.conf |  19 ++
 .../58-noto-sans-anatolian-hieroglyphs.conf   |  19 ++
 .../conf.d/58-noto-sans-avestan.conf          |  19 ++
 .../conf.d/58-noto-sans-bassa-vah.conf        |  19 ++
 .../conf.d/58-noto-sans-bhaiksuki.conf        |  19 ++
 .../conf.d/58-noto-sans-brahmi.conf           |  19 ++
 .../conf.d/58-noto-sans-carian.conf           |  19 ++
 .../58-noto-sans-caucasian-albanian.conf      |  19 ++
 .../conf.d/58-noto-sans-chakma.conf           |  19 ++
 .../conf.d/58-noto-sans-chorasmian.conf       |  19 ++
 .../conf.d/58-noto-sans-cypriot.conf          |  19 ++
 .../conf.d/58-noto-sans-cypro-minoan.conf     |  19 ++
 .../conf.d/58-noto-sans-deseret.conf          |  19 ++
 .../conf.d/58-noto-sans-duployan.conf         |  19 ++
 .../58-noto-sans-egyptian-hieroglyphs.conf    |  19 ++
 .../conf.d/58-noto-sans-elbasan.conf          |  19 ++
 .../conf.d/58-noto-sans-elymaic.conf          |  19 ++
 .../conf.d/58-noto-sans-glagolitic.conf       |  19 ++
 .../conf.d/58-noto-sans-grantha.conf          |  19 ++
 .../conf.d/58-noto-sans-gunjala-gondi.conf    |  19 ++
 .../conf.d/58-noto-sans-hanifi-rohingya.conf  |  19 ++
 .../conf.d/58-noto-sans-hatran.conf           |  19 ++
 .../conf.d/58-noto-sans-imperial-aramaic.conf |  19 ++
 .../58-noto-sans-indic-siyaq-numbers.conf     |  19 ++
 .../58-noto-sans-inscriptional-pahlavi.conf   |  19 ++
 .../58-noto-sans-inscriptional-parthian.conf  |  19 ++
 .../conf.d/58-noto-sans-javanese.conf         |  19 ++
 .../conf.d/58-noto-sans-kaithi.conf           |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-kawi.conf  |  19 ++
 .../conf.d/58-noto-sans-kayah-li.conf         |  19 ++
 .../conf.d/58-noto-sans-kharoshthi.conf       |  19 ++
 .../conf.d/58-noto-sans-khojki.conf           |  19 ++
 .../conf.d/58-noto-sans-khudawadi.conf        |  19 ++
 .../conf.d/58-noto-sans-linear-a.conf         |  19 ++
 .../conf.d/58-noto-sans-linear-b.conf         |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-lisu.conf  |  19 ++
 .../conf.d/58-noto-sans-lycian.conf           |  19 ++
 .../conf.d/58-noto-sans-lydian.conf           |  19 ++
 .../conf.d/58-noto-sans-mahajani.conf         |  19 ++
 .../conf.d/58-noto-sans-mandaic.conf          |  19 ++
 .../conf.d/58-noto-sans-manichaean.conf       |  19 ++
 .../conf.d/58-noto-sans-marchen.conf          |  19 ++
 .../conf.d/58-noto-sans-masaram-gondi.conf    |  19 ++
 .../conf.d/58-noto-sans-mayan-numerals.conf   |  19 ++
 .../conf.d/58-noto-sans-medefaidrin.conf      |  19 ++
 .../conf.d/58-noto-sans-meetei-mayek.conf     |  19 ++
 .../conf.d/58-noto-sans-mende-kikakui.conf    |  19 ++
 .../conf.d/58-noto-sans-meroitic.conf         |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-miao.conf  |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-modi.conf  |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-mro.conf   |  19 ++
 .../conf.d/58-noto-sans-multani.conf          |  19 ++
 .../conf.d/58-noto-sans-nabataean.conf        |  19 ++
 .../conf.d/58-noto-sans-nag-mundari.conf      |  19 ++
 .../conf.d/58-noto-sans-nandinagari.conf      |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-newa.conf  |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-nushu.conf |  19 ++
 .../conf.d/58-noto-sans-ol-chiki.conf         |  19 ++
 .../conf.d/58-noto-sans-old-hungarian.conf    |  19 ++
 .../conf.d/58-noto-sans-old-italic.conf       |  19 ++
 .../58-noto-sans-old-north-arabian.conf       |  19 ++
 .../conf.d/58-noto-sans-old-permic.conf       |  19 ++
 .../conf.d/58-noto-sans-old-persian.conf      |  19 ++
 .../conf.d/58-noto-sans-old-sogdian.conf      |  19 ++
 .../58-noto-sans-old-south-arabian.conf       |  19 ++
 .../conf.d/58-noto-sans-old-turkic.conf       |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-osage.conf |  19 ++
 .../conf.d/58-noto-sans-osmanya.conf          |  19 ++
 .../conf.d/58-noto-sans-pahawh-hmong.conf     |  19 ++
 .../conf.d/58-noto-sans-palmyrene.conf        |  19 ++
 .../conf.d/58-noto-sans-pau-cin-hau.conf      |  19 ++
 .../conf.d/58-noto-sans-phagspa.conf          |  19 ++
 .../conf.d/58-noto-sans-phoenician.conf       |  19 ++
 .../conf.d/58-noto-sans-psalter-pahlavi.conf  |  19 ++
 .../conf.d/58-noto-sans-samaritan.conf        |  19 ++
 .../conf.d/58-noto-sans-sharada.conf          |  19 ++
 .../conf.d/58-noto-sans-siddham.conf          |  19 ++
 .../conf.d/58-noto-sans-signwriting.conf      |  19 ++
 .../conf.d/58-noto-sans-sogdian.conf          |  19 ++
 .../conf.d/58-noto-sans-sora-sompeng.conf     |  19 ++
 .../conf.d/58-noto-sans-soyombo.conf          |  19 ++
 .../conf.d/58-noto-sans-sundanese.conf        |  19 ++
 .../conf.d/58-noto-sans-syloti-nagri.conf     |  19 ++
 .../conf.d/58-noto-sans-symbols-2.conf        |  19 ++
 .../conf.d/58-noto-sans-symbols.conf          |  19 ++
 .../conf.d/58-noto-sans-tagalog.conf          |  19 ++
 .../conf.d/58-noto-sans-tai-le.conf           |  19 ++
 .../conf.d/58-noto-sans-tai-tham.conf         |  19 ++
 .../conf.d/58-noto-sans-tai-viet.conf         |  19 ++
 .../noto-fonts/conf.d/58-noto-sans-takri.conf |  19 ++
 .../conf.d/58-noto-sans-tangsa.conf           |  19 ++
 .../conf.d/58-noto-sans-tirhuta.conf          |  19 ++
 .../conf.d/58-noto-sans-ugaritic.conf         |  19 ++
 .../conf.d/58-noto-sans-vithkuqi.conf         |  19 ++
 .../conf.d/58-noto-sans-wancho.conf           |  19 ++
 .../conf.d/58-noto-sans-warang-citi.conf      |  19 ++
 .../no/noto-fonts/conf.d/58-noto-sans-yi.conf |  19 ++
 .../conf.d/58-noto-sans-zanabazar-square.conf |  19 ++
 .../noto-fonts/conf.d/58-noto-serif-ahom.conf |  19 ++
 .../conf.d/58-noto-serif-dives-akuru.conf     |  19 ++
 .../conf.d/58-noto-serif-dogra.conf           |  19 ++
 .../conf.d/58-noto-serif-grantha.conf         |  19 ++
 .../conf.d/58-noto-serif-hentaigana.conf      |  19 ++
 .../58-noto-serif-khitan-small-script.conf    |  19 ++
 .../conf.d/58-noto-serif-khojki.conf          |  19 ++
 .../conf.d/58-noto-serif-makasar.conf         |  19 ++
 .../conf.d/58-noto-serif-np-hmong.conf        |  19 ++
 .../conf.d/58-noto-serif-old-uyghur.conf      |  19 ++
 .../conf.d/58-noto-serif-ottoman-siyaq.conf   |  19 ++
 .../conf.d/58-noto-serif-tangut.conf          |  19 ++
 .../conf.d/58-noto-serif-todhri.conf          |  19 ++
 .../noto-fonts/conf.d/58-noto-serif-toto.conf |  19 ++
 .../conf.d/58-noto-serif-vithkuqi.conf        |  19 ++
 .../conf.d/58-noto-serif-yezidi.conf          |  19 ++
 .../conf.d/58-noto-traditional-nushu.conf     |  19 ++
 .../conf.d/62-noto-naskh-arabic-ui.conf       |  19 ++
 .../conf.d/62-noto-sans-arabic-ui.conf        |  19 ++
 .../noto-fonts/conf.d/62-noto-sans-math.conf  |  19 ++
 .../62-noto-znamenny-musical-notation.conf    |   4 +
 .../conf.d/65-0-noto-rashi-hebrew.conf        |  22 ++
 .../conf.d/65-0-noto-sans-armenian.conf       |  22 ++
 .../conf.d/65-0-noto-sans-bengali.conf        |  77 +++++
 .../65-0-noto-sans-canadian-aboriginal.conf   |  22 ++
 .../conf.d/65-0-noto-sans-cherokee.conf       |  22 ++
 .../conf.d/65-0-noto-sans-devanagari.conf     | 319 ++++++++++++++++++
 .../conf.d/65-0-noto-sans-ethiopic.conf       | 187 ++++++++++
 .../conf.d/65-0-noto-sans-gujarati.conf       |  33 ++
 .../conf.d/65-0-noto-sans-gurmukhi.conf       |  22 ++
 .../conf.d/65-0-noto-sans-hebrew.conf         |  55 +++
 .../conf.d/65-0-noto-sans-kannada.conf        |  33 ++
 .../conf.d/65-0-noto-sans-khmer.conf          |  33 ++
 .../noto-fonts/conf.d/65-0-noto-sans-lao.conf |  22 ++
 .../conf.d/65-0-noto-sans-oriya.conf          |  33 ++
 .../conf.d/65-0-noto-sans-sinhala.conf        |  45 +++
 .../conf.d/65-0-noto-sans-tamil.conf          |  33 ++
 .../conf.d/65-0-noto-sans-telugu.conf         |  33 ++
 .../conf.d/65-0-noto-sans-thaana.conf         |  22 ++
 .../conf.d/65-0-noto-sans-thai.conf           |  33 ++
 .../conf.d/65-0-noto-serif-armenian.conf      |  22 ++
 .../conf.d/65-0-noto-serif-bengali.conf       |  44 +++
 .../conf.d/65-0-noto-serif-devanagari.conf    | 165 +++++++++
 .../conf.d/65-0-noto-serif-ethiopic.conf      |  99 ++++++
 .../conf.d/65-0-noto-serif-gujarati.conf      |  22 ++
 .../conf.d/65-0-noto-serif-gurmukhi.conf      |  22 ++
 .../conf.d/65-0-noto-serif-kannada.conf       |  22 ++
 .../conf.d/65-0-noto-serif-khmer.conf         |  22 ++
 .../conf.d/65-0-noto-serif-lao.conf           |  22 ++
 .../conf.d/65-0-noto-serif-oriya.conf         |  22 ++
 .../conf.d/65-0-noto-serif-sinhala.conf       |  22 ++
 .../conf.d/65-0-noto-serif-tamil.conf         |  22 ++
 .../conf.d/65-0-noto-serif-telugu.conf        |  22 ++
 .../conf.d/65-0-noto-serif-thai.conf          |  22 ++
 .../conf.d/66-noto-nastaliq-urdu.conf         |  22 ++
 .../conf.d/66-noto-sans-balinese.conf         |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-bamum.conf |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-batak.conf |  22 ++
 .../conf.d/66-noto-sans-buginese.conf         |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-buhid.conf |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-cham.conf  |  22 ++
 .../conf.d/66-noto-sans-coptic.conf           |  22 ++
 .../conf.d/66-noto-sans-cuneiform.conf        |  22 ++
 .../conf.d/66-noto-sans-gothic.conf           |  22 ++
 .../conf.d/66-noto-sans-hanunoo.conf          |  22 ++
 .../conf.d/66-noto-sans-lao-looped.conf       |  22 ++
 .../conf.d/66-noto-sans-lepcha.conf           |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-limbu.conf |  22 ++
 .../conf.d/66-noto-sans-malayalam.conf        |  22 ++
 .../conf.d/66-noto-sans-mongolian.conf        |  22 ++
 .../conf.d/66-noto-sans-myanmar.conf          |  22 ++
 .../conf.d/66-noto-sans-new-tai-lue.conf      |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-nko.conf   |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-ogham.conf |  22 ++
 .../conf.d/66-noto-sans-rejang.conf           |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-runic.conf |  22 ++
 .../conf.d/66-noto-sans-saurashtra.conf       |  22 ++
 .../conf.d/66-noto-sans-shavian.conf          |  22 ++
 .../conf.d/66-noto-sans-sunuwar.conf          |  22 ++
 .../conf.d/66-noto-sans-syriac-eastern.conf   |  22 ++
 .../conf.d/66-noto-sans-syriac-western.conf   |  22 ++
 .../conf.d/66-noto-sans-syriac.conf           |  22 ++
 .../conf.d/66-noto-sans-tagbanwa.conf         |  22 ++
 .../conf.d/66-noto-sans-tamil-supplement.conf |  22 ++
 .../conf.d/66-noto-sans-thai-looped.conf      |  22 ++
 .../conf.d/66-noto-sans-tifinagh-adrar.conf   |  22 ++
 ...66-noto-sans-tifinagh-agraw-imazighen.conf |  22 ++
 .../conf.d/66-noto-sans-tifinagh-ahaggar.conf |  22 ++
 .../conf.d/66-noto-sans-tifinagh-air.conf     |  22 ++
 .../conf.d/66-noto-sans-tifinagh-apt.conf     |  22 ++
 .../conf.d/66-noto-sans-tifinagh-azawagh.conf |  22 ++
 .../conf.d/66-noto-sans-tifinagh-ghat.conf    |  22 ++
 .../conf.d/66-noto-sans-tifinagh-hawad.conf   |  22 ++
 .../66-noto-sans-tifinagh-rhissa-ixa.conf     |  22 ++
 .../conf.d/66-noto-sans-tifinagh-sil.conf     |  22 ++
 .../66-noto-sans-tifinagh-tawellemmet.conf    |  22 ++
 .../conf.d/66-noto-sans-tifinagh.conf         |  22 ++
 .../noto-fonts/conf.d/66-noto-sans-vai.conf   |  22 ++
 .../conf.d/66-noto-serif-balinese.conf        |  22 ++
 .../conf.d/66-noto-serif-hebrew.conf          |  33 ++
 .../conf.d/66-noto-serif-malayalam.conf       |  22 ++
 .../conf.d/66-noto-serif-myanmar.conf         |  22 ++
 .../conf.d/66-noto-serif-tibetan.conf         |  33 ++
 .../conf.d/67-noto-sans-bengali-ui.conf       |  44 +++
 .../conf.d/67-noto-sans-devanagari-ui.conf    | 165 +++++++++
 .../conf.d/67-noto-sans-gujarati-ui.conf      |  22 ++
 .../conf.d/67-noto-sans-gurmukhi-ui.conf      |  22 ++
 .../conf.d/67-noto-sans-kannada-ui.conf       |  22 ++
 .../conf.d/67-noto-sans-malayalam-ui.conf     |  22 ++
 .../conf.d/67-noto-sans-nko-unjoined.conf     |  22 ++
 .../conf.d/67-noto-sans-sinhala-ui.conf       |  22 ++
 .../conf.d/67-noto-sans-tamil-ui.conf         |  22 ++
 .../conf.d/67-noto-sans-telugu-ui.conf        |  22 ++
 pkgs/by-name/no/noto-fonts/package.nix        |  15 +
 224 files changed, 5629 insertions(+)
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/56-noto-naskh-arabic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-arabic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-georgian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-mono.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif-georgian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-rotated.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-vertical.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-kufi-arabic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-music.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam-unjoined.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-anatolian-hieroglyphs.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-avestan.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bassa-vah.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bhaiksuki.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-brahmi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-carian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-caucasian-albanian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chakma.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chorasmian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypriot.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypro-minoan.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-deseret.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-duployan.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-egyptian-hieroglyphs.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elbasan.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elymaic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-glagolitic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-grantha.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-gunjala-gondi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hanifi-rohingya.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hatran.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-imperial-aramaic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-indic-siyaq-numbers.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-pahlavi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-parthian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-javanese.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kaithi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kawi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kayah-li.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kharoshthi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khojki.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khudawadi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-a.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-b.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lisu.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lycian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lydian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mahajani.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mandaic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-manichaean.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-marchen.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-masaram-gondi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mayan-numerals.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-medefaidrin.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meetei-mayek.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mende-kikakui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meroitic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-miao.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-modi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mro.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-multani.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nabataean.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nag-mundari.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nandinagari.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-newa.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nushu.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ol-chiki.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-hungarian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-italic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-north-arabian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-permic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-persian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-sogdian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-south-arabian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-turkic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osage.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osmanya.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pahawh-hmong.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-palmyrene.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pau-cin-hau.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phagspa.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phoenician.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-psalter-pahlavi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-samaritan.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sharada.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-siddham.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-signwriting.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sogdian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sora-sompeng.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-soyombo.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sundanese.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-syloti-nagri.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols-2.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tagalog.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-le.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-tham.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-viet.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-takri.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tangsa.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tirhuta.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ugaritic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-vithkuqi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-wancho.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-warang-citi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-yi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-zanabazar-square.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ahom.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dives-akuru.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dogra.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-grantha.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-hentaigana.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khitan-small-script.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khojki.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-makasar.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-np-hmong.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-old-uyghur.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ottoman-siyaq.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-tangut.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-todhri.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-toto.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-vithkuqi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-yezidi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/58-noto-traditional-nushu.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/62-noto-naskh-arabic-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-arabic-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-math.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/62-noto-znamenny-musical-notation.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-rashi-hebrew.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-armenian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-bengali.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-canadian-aboriginal.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-cherokee.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-devanagari.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-ethiopic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gujarati.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gurmukhi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-hebrew.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-kannada.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-khmer.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-lao.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-oriya.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-sinhala.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-tamil.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-telugu.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thaana.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thai.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-armenian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-bengali.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-devanagari.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-ethiopic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gujarati.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gurmukhi.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-kannada.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-khmer.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-lao.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-oriya.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-sinhala.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-tamil.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-telugu.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-thai.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-nastaliq-urdu.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-balinese.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-bamum.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-batak.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buginese.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buhid.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cham.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-coptic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cuneiform.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-gothic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-hanunoo.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lao-looped.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lepcha.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-limbu.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-malayalam.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-mongolian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-myanmar.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-new-tai-lue.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-nko.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-ogham.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-rejang.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-runic.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-saurashtra.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-shavian.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-sunuwar.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-eastern.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-western.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tagbanwa.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tamil-supplement.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-thai-looped.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-adrar.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-agraw-imazighen.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ahaggar.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-air.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-apt.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-azawagh.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ghat.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-hawad.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-rhissa-ixa.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-sil.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-tawellemmet.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-vai.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-balinese.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-hebrew.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-malayalam.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-myanmar.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-tibetan.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-bengali-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-devanagari-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gujarati-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gurmukhi-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-kannada-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-malayalam-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-nko-unjoined.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-sinhala-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-tamil-ui.conf
 create mode 100644 pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-telugu-ui.conf

diff --git a/pkgs/by-name/no/noto-fonts/conf.d/56-noto-naskh-arabic.conf b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-naskh-arabic.conf
new file mode 100644
index 000000000000..32fb8b3ae7a5
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-naskh-arabic.conf
@@ -0,0 +1,31 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Naskh Arabic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Naskh Arabic</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <test name="lang">
+      <string>ar</string>
+    </test>
+    <edit name="family" mode="prepend" binding="same">
+      <string>Noto Sans Arabic</string>
+      <string>Noto Naskh Arabic</string>
+    </edit>
+  </match>
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-arabic.conf b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-arabic.conf
new file mode 100644
index 000000000000..82c9cae3357f
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-arabic.conf
@@ -0,0 +1,27 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Arabic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Arabic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Arabic</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-georgian.conf b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-georgian.conf
new file mode 100644
index 000000000000..172d884189d6
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-georgian.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ka</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Georgian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Georgian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ka</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Georgian</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-mono.conf b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-mono.conf
new file mode 100644
index 000000000000..462bd93fd658
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans-mono.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mono</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mono</family>
+    <default>
+      <family>monospace</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans.conf b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans.conf
new file mode 100644
index 000000000000..efbfcb525245
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-sans.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif-georgian.conf b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif-georgian.conf
new file mode 100644
index 000000000000..915c9f666d88
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif-georgian.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ka</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Georgian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Georgian</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif.conf b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif.conf
new file mode 100644
index 000000000000..5ff22cdcbcca
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/56-noto-serif.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-rotated.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-rotated.conf
new file mode 100644
index 000000000000..bd89d165bde7
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-rotated.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>fangsong</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Fangsong KSS Rotated</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Fangsong KSS Rotated</family>
+    <default>
+      <family>fangsong</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-vertical.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-vertical.conf
new file mode 100644
index 000000000000..62c3b7ffd2d3
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-fangsong-kss-vertical.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>fangsong</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Fangsong KSS Vertical</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Fangsong KSS Vertical</family>
+    <default>
+      <family>fangsong</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-kufi-arabic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-kufi-arabic.conf
new file mode 100644
index 000000000000..e9acd2c7c366
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-kufi-arabic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Kufi Arabic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Kufi Arabic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-music.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-music.conf
new file mode 100644
index 000000000000..c98d5f0cf05d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-music.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>fantasy</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Music</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Music</family>
+    <default>
+      <family>fantasy</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam-unjoined.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam-unjoined.conf
new file mode 100644
index 000000000000..6750a51cb13e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam-unjoined.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Adlam Unjoined</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Adlam Unjoined</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam.conf
new file mode 100644
index 000000000000..b2fe092b995f
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-adlam.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Adlam</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Adlam</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-anatolian-hieroglyphs.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-anatolian-hieroglyphs.conf
new file mode 100644
index 000000000000..bf32b3fa5bb9
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-anatolian-hieroglyphs.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Anatolian Hieroglyphs</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Anatolian Hieroglyphs</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-avestan.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-avestan.conf
new file mode 100644
index 000000000000..deab647c5a86
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-avestan.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Avestan</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Avestan</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bassa-vah.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bassa-vah.conf
new file mode 100644
index 000000000000..bf5b9ae0aef5
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bassa-vah.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bassa Vah</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Bassa Vah</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bhaiksuki.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bhaiksuki.conf
new file mode 100644
index 000000000000..94c6cd84ce38
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-bhaiksuki.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bhaiksuki</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Bhaiksuki</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-brahmi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-brahmi.conf
new file mode 100644
index 000000000000..b528b4fc4050
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-brahmi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Brahmi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Brahmi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-carian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-carian.conf
new file mode 100644
index 000000000000..0b744f310c1c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-carian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Carian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Carian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-caucasian-albanian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-caucasian-albanian.conf
new file mode 100644
index 000000000000..d2b855c02fca
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-caucasian-albanian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Caucasian Albanian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Caucasian Albanian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chakma.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chakma.conf
new file mode 100644
index 000000000000..7f8b24001816
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chakma.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Chakma</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Chakma</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chorasmian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chorasmian.conf
new file mode 100644
index 000000000000..7606e8763f34
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-chorasmian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Chorasmian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Chorasmian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypriot.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypriot.conf
new file mode 100644
index 000000000000..7be516379a52
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypriot.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Cypriot</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Cypriot</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypro-minoan.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypro-minoan.conf
new file mode 100644
index 000000000000..dba9de5a8479
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-cypro-minoan.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Cypro Minoan</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Cypro Minoan</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-deseret.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-deseret.conf
new file mode 100644
index 000000000000..06d7b5505898
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-deseret.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Deseret</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Deseret</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-duployan.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-duployan.conf
new file mode 100644
index 000000000000..8a184b0f6cd7
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-duployan.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Duployan</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Duployan</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-egyptian-hieroglyphs.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-egyptian-hieroglyphs.conf
new file mode 100644
index 000000000000..ece7acba31b8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-egyptian-hieroglyphs.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Egyptian Hieroglyphs</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Egyptian Hieroglyphs</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elbasan.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elbasan.conf
new file mode 100644
index 000000000000..36344b1ca68c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elbasan.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Elbasan</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Elbasan</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elymaic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elymaic.conf
new file mode 100644
index 000000000000..2cd7d122ef36
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-elymaic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Elymaic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Elymaic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-glagolitic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-glagolitic.conf
new file mode 100644
index 000000000000..5f488e858b73
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-glagolitic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Glagolitic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Glagolitic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-grantha.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-grantha.conf
new file mode 100644
index 000000000000..09343b509829
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-grantha.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Grantha</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Grantha</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-gunjala-gondi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-gunjala-gondi.conf
new file mode 100644
index 000000000000..f303b2010a05
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-gunjala-gondi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Gunjala Gondi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Gunjala Gondi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hanifi-rohingya.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hanifi-rohingya.conf
new file mode 100644
index 000000000000..e0cd6cbde388
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hanifi-rohingya.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Hanifi Rohingya</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Hanifi Rohingya</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hatran.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hatran.conf
new file mode 100644
index 000000000000..3a352f402e53
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-hatran.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Hatran</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Hatran</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-imperial-aramaic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-imperial-aramaic.conf
new file mode 100644
index 000000000000..303bc55ac5db
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-imperial-aramaic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Imperial Aramaic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Imperial Aramaic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-indic-siyaq-numbers.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-indic-siyaq-numbers.conf
new file mode 100644
index 000000000000..d6e276e2b89a
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-indic-siyaq-numbers.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Indic Siyaq Numbers</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Indic Siyaq Numbers</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-pahlavi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-pahlavi.conf
new file mode 100644
index 000000000000..ad07cda603a6
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-pahlavi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Inscriptional Pahlavi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Inscriptional Pahlavi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-parthian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-parthian.conf
new file mode 100644
index 000000000000..eac63747959a
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-inscriptional-parthian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Inscriptional Parthian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Inscriptional Parthian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-javanese.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-javanese.conf
new file mode 100644
index 000000000000..b54bfe14397f
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-javanese.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Javanese</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Javanese</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kaithi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kaithi.conf
new file mode 100644
index 000000000000..d23deb71602e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kaithi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Kaithi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Kaithi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kawi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kawi.conf
new file mode 100644
index 000000000000..d9bca07f6826
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kawi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Kawi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Kawi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kayah-li.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kayah-li.conf
new file mode 100644
index 000000000000..ad6a15680847
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kayah-li.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Kayah Li</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Kayah Li</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kharoshthi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kharoshthi.conf
new file mode 100644
index 000000000000..ed3bbe177cd8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-kharoshthi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Kharoshthi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Kharoshthi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khojki.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khojki.conf
new file mode 100644
index 000000000000..d654a12c6d3b
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khojki.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Khojki</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Khojki</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khudawadi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khudawadi.conf
new file mode 100644
index 000000000000..fd06bfea5dc7
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-khudawadi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Khudawadi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Khudawadi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-a.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-a.conf
new file mode 100644
index 000000000000..8908da986a3d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-a.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Linear A</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Linear A</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-b.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-b.conf
new file mode 100644
index 000000000000..4ffdb3835529
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-linear-b.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Linear B</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Linear B</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lisu.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lisu.conf
new file mode 100644
index 000000000000..d04fc93d2c72
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lisu.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Lisu</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Lisu</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lycian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lycian.conf
new file mode 100644
index 000000000000..ccb0b7220215
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lycian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Lycian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Lycian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lydian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lydian.conf
new file mode 100644
index 000000000000..0250995b242a
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-lydian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Lydian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Lydian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mahajani.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mahajani.conf
new file mode 100644
index 000000000000..03431f1d6702
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mahajani.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mahajani</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mahajani</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mandaic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mandaic.conf
new file mode 100644
index 000000000000..04d8bb567ba5
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mandaic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mandaic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mandaic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-manichaean.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-manichaean.conf
new file mode 100644
index 000000000000..0d52c19827b9
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-manichaean.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Manichaean</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Manichaean</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-marchen.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-marchen.conf
new file mode 100644
index 000000000000..620ce3a9e6e8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-marchen.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Marchen</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Marchen</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-masaram-gondi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-masaram-gondi.conf
new file mode 100644
index 000000000000..788508adc5f2
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-masaram-gondi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Masaram Gondi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Masaram Gondi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mayan-numerals.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mayan-numerals.conf
new file mode 100644
index 000000000000..64984a2da18d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mayan-numerals.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mayan Numerals</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mayan Numerals</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-medefaidrin.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-medefaidrin.conf
new file mode 100644
index 000000000000..afec31ab6ca8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-medefaidrin.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Medefaidrin</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Medefaidrin</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meetei-mayek.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meetei-mayek.conf
new file mode 100644
index 000000000000..68ee6743d6e8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meetei-mayek.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Meetei Mayek</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Meetei Mayek</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mende-kikakui.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mende-kikakui.conf
new file mode 100644
index 000000000000..f65588298e78
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mende-kikakui.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mende Kikakui</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mende Kikakui</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meroitic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meroitic.conf
new file mode 100644
index 000000000000..d2f98f4c9bdf
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-meroitic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Meroitic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Meroitic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-miao.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-miao.conf
new file mode 100644
index 000000000000..10b3a1b50c34
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-miao.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Miao</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Miao</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-modi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-modi.conf
new file mode 100644
index 000000000000..c0034cf4bdd6
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-modi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Modi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Modi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mro.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mro.conf
new file mode 100644
index 000000000000..6b2fddd04bb4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-mro.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mro</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mro</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-multani.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-multani.conf
new file mode 100644
index 000000000000..7092c324097b
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-multani.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Multani</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Multani</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nabataean.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nabataean.conf
new file mode 100644
index 000000000000..c18335e1725d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nabataean.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Nabataean</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Nabataean</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nag-mundari.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nag-mundari.conf
new file mode 100644
index 000000000000..226ef9afff32
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nag-mundari.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Nag Mundari</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Nag Mundari</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nandinagari.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nandinagari.conf
new file mode 100644
index 000000000000..e24011056cb3
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nandinagari.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Nandinagari</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Nandinagari</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-newa.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-newa.conf
new file mode 100644
index 000000000000..b7e9abcfe97c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-newa.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Newa</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Newa</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nushu.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nushu.conf
new file mode 100644
index 000000000000..3283bab4675e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-nushu.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Nushu</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Nushu</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ol-chiki.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ol-chiki.conf
new file mode 100644
index 000000000000..d7f0137166bc
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ol-chiki.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ol Chiki</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Ol Chiki</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-hungarian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-hungarian.conf
new file mode 100644
index 000000000000..b1f7db8b9cd9
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-hungarian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old Hungarian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old Hungarian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-italic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-italic.conf
new file mode 100644
index 000000000000..af7563488484
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-italic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old Italic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old Italic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-north-arabian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-north-arabian.conf
new file mode 100644
index 000000000000..24b585397762
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-north-arabian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old North Arabian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old North Arabian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-permic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-permic.conf
new file mode 100644
index 000000000000..c11aacb0a603
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-permic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old Permic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old Permic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-persian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-persian.conf
new file mode 100644
index 000000000000..9a19f7c060c0
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-persian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old Persian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old Persian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-sogdian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-sogdian.conf
new file mode 100644
index 000000000000..8bb5853fb3cb
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-sogdian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old Sogdian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old Sogdian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-south-arabian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-south-arabian.conf
new file mode 100644
index 000000000000..c93290e27ca1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-south-arabian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old South Arabian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old South Arabian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-turkic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-turkic.conf
new file mode 100644
index 000000000000..41f2f3ba6652
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-old-turkic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Old Turkic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Old Turkic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osage.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osage.conf
new file mode 100644
index 000000000000..ca7db3c63888
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osage.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Osage</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Osage</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osmanya.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osmanya.conf
new file mode 100644
index 000000000000..1fd9437ba51f
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-osmanya.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Osmanya</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Osmanya</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pahawh-hmong.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pahawh-hmong.conf
new file mode 100644
index 000000000000..75038de3fc1a
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pahawh-hmong.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Pahawh Hmong</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Pahawh Hmong</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-palmyrene.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-palmyrene.conf
new file mode 100644
index 000000000000..2ab0913a3a59
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-palmyrene.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Palmyrene</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Palmyrene</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pau-cin-hau.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pau-cin-hau.conf
new file mode 100644
index 000000000000..cd9e775aec5c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-pau-cin-hau.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Pau Cin Hau</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Pau Cin Hau</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phagspa.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phagspa.conf
new file mode 100644
index 000000000000..aa76b8c2e40c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phagspa.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans PhagsPa</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans PhagsPa</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phoenician.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phoenician.conf
new file mode 100644
index 000000000000..d006271c59f4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-phoenician.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Phoenician</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Phoenician</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-psalter-pahlavi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-psalter-pahlavi.conf
new file mode 100644
index 000000000000..b55e76944b89
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-psalter-pahlavi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Psalter Pahlavi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Psalter Pahlavi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-samaritan.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-samaritan.conf
new file mode 100644
index 000000000000..5dfc51acb09d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-samaritan.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Samaritan</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Samaritan</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sharada.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sharada.conf
new file mode 100644
index 000000000000..d25df5fb5584
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sharada.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sharada</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Sharada</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-siddham.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-siddham.conf
new file mode 100644
index 000000000000..3b96da0c4680
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-siddham.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Siddham</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Siddham</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-signwriting.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-signwriting.conf
new file mode 100644
index 000000000000..6e70ca633534
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-signwriting.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans SignWriting</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans SignWriting</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sogdian.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sogdian.conf
new file mode 100644
index 000000000000..3ceb87295e17
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sogdian.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sogdian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Sogdian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sora-sompeng.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sora-sompeng.conf
new file mode 100644
index 000000000000..09ae3abbce4c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sora-sompeng.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sora Sompeng</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Sora Sompeng</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-soyombo.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-soyombo.conf
new file mode 100644
index 000000000000..a19699e081af
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-soyombo.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Soyombo</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Soyombo</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sundanese.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sundanese.conf
new file mode 100644
index 000000000000..f2921de1b6f8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-sundanese.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sundanese</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Sundanese</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-syloti-nagri.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-syloti-nagri.conf
new file mode 100644
index 000000000000..ec6c5955e0f6
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-syloti-nagri.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Syloti Nagri</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Syloti Nagri</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols-2.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols-2.conf
new file mode 100644
index 000000000000..2aae440a35c7
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols-2.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>fantasy</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Symbols 2</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Symbols 2</family>
+    <default>
+      <family>fantasy</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols.conf
new file mode 100644
index 000000000000..f23d2a8e71da
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-symbols.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>fantasy</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Symbols</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Symbols</family>
+    <default>
+      <family>fantasy</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tagalog.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tagalog.conf
new file mode 100644
index 000000000000..7fba241e5452
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tagalog.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tagalog</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tagalog</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-le.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-le.conf
new file mode 100644
index 000000000000..da96a33ba0b2
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-le.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tai Le</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tai Le</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-tham.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-tham.conf
new file mode 100644
index 000000000000..5e7f3bcea137
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-tham.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tai Tham</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tai Tham</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-viet.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-viet.conf
new file mode 100644
index 000000000000..4d2f818b0fda
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tai-viet.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tai Viet</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tai Viet</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-takri.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-takri.conf
new file mode 100644
index 000000000000..a4fffba0f217
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-takri.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Takri</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Takri</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tangsa.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tangsa.conf
new file mode 100644
index 000000000000..a35654aa6040
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tangsa.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tangsa</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tangsa</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tirhuta.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tirhuta.conf
new file mode 100644
index 000000000000..0c8cdec1efca
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-tirhuta.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tirhuta</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tirhuta</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ugaritic.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ugaritic.conf
new file mode 100644
index 000000000000..4e2884a58b15
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-ugaritic.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ugaritic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Ugaritic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-vithkuqi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-vithkuqi.conf
new file mode 100644
index 000000000000..5a4ce6ea57ec
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-vithkuqi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Vithkuqi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Vithkuqi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-wancho.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-wancho.conf
new file mode 100644
index 000000000000..d5dd33146dde
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-wancho.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Wancho</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Wancho</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-warang-citi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-warang-citi.conf
new file mode 100644
index 000000000000..5d016a7166c6
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-warang-citi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Warang Citi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Warang Citi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-yi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-yi.conf
new file mode 100644
index 000000000000..11de813fbd0c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-yi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Yi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Yi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-zanabazar-square.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-zanabazar-square.conf
new file mode 100644
index 000000000000..97a2ed9106c6
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-sans-zanabazar-square.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Zanabazar Square</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Zanabazar Square</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ahom.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ahom.conf
new file mode 100644
index 000000000000..2b0429ceadae
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ahom.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ahom</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Ahom</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dives-akuru.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dives-akuru.conf
new file mode 100644
index 000000000000..2c4ec0e84aa5
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dives-akuru.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Dives Akuru</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Dives Akuru</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dogra.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dogra.conf
new file mode 100644
index 000000000000..fa8e632bf46b
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-dogra.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Dogra</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Dogra</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-grantha.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-grantha.conf
new file mode 100644
index 000000000000..544c4477c935
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-grantha.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Grantha</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Grantha</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-hentaigana.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-hentaigana.conf
new file mode 100644
index 000000000000..052c4e1324ff
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-hentaigana.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Hentaigana</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Hentaigana</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khitan-small-script.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khitan-small-script.conf
new file mode 100644
index 000000000000..18c0cb83cc6e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khitan-small-script.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Khitan Small Script</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Khitan Small Script</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khojki.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khojki.conf
new file mode 100644
index 000000000000..6a377d8852ac
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-khojki.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Khojki</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Khojki</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-makasar.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-makasar.conf
new file mode 100644
index 000000000000..805643bd39f2
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-makasar.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Makasar</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Makasar</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-np-hmong.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-np-hmong.conf
new file mode 100644
index 000000000000..717d8919aaa5
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-np-hmong.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif NP Hmong</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif NP Hmong</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-old-uyghur.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-old-uyghur.conf
new file mode 100644
index 000000000000..01531f8ef0f1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-old-uyghur.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Old Uyghur</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Old Uyghur</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ottoman-siyaq.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ottoman-siyaq.conf
new file mode 100644
index 000000000000..a26582363be7
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-ottoman-siyaq.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ottoman Siyaq</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Ottoman Siyaq</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-tangut.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-tangut.conf
new file mode 100644
index 000000000000..1acc9bc5d1a0
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-tangut.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Tangut</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Tangut</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-todhri.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-todhri.conf
new file mode 100644
index 000000000000..f36d017a48f9
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-todhri.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Todhri</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Todhri</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-toto.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-toto.conf
new file mode 100644
index 000000000000..ac8d4da5cbe8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-toto.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Toto</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Toto</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-vithkuqi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-vithkuqi.conf
new file mode 100644
index 000000000000..9757978b629d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-vithkuqi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Vithkuqi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Vithkuqi</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-yezidi.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-yezidi.conf
new file mode 100644
index 000000000000..7f7bd6f45dbe
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-serif-yezidi.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Yezidi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Yezidi</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/58-noto-traditional-nushu.conf b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-traditional-nushu.conf
new file mode 100644
index 000000000000..820e6208e527
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/58-noto-traditional-nushu.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Traditional Nushu</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Traditional Nushu</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/62-noto-naskh-arabic-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-naskh-arabic-ui.conf
new file mode 100644
index 000000000000..04c5ed0175ba
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-naskh-arabic-ui.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Naskh Arabic UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Naskh Arabic UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-arabic-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-arabic-ui.conf
new file mode 100644
index 000000000000..e79b0b0f13d5
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-arabic-ui.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Arabic UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Arabic UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-math.conf b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-math.conf
new file mode 100644
index 000000000000..65a80fb99a0a
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-sans-math.conf
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Math</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Math</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/62-noto-znamenny-musical-notation.conf b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-znamenny-musical-notation.conf
new file mode 100644
index 000000000000..774280169328
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/62-noto-znamenny-musical-notation.conf
@@ -0,0 +1,4 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-rashi-hebrew.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-rashi-hebrew.conf
new file mode 100644
index 000000000000..06febf4c51bd
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-rashi-hebrew.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>he</string>
+    </test>
+    <test name="family">
+      <string>cursive</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Rashi Hebrew</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Rashi Hebrew</family>
+    <default>
+      <family>cursive</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-armenian.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-armenian.conf
new file mode 100644
index 000000000000..7f6789054cc1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-armenian.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hy</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Armenian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Armenian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-bengali.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-bengali.conf
new file mode 100644
index 000000000000..67e1a169f649
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-bengali.conf
@@ -0,0 +1,77 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>as</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bn</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mni</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Bengali</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>as</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bn</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mni</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-canadian-aboriginal.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-canadian-aboriginal.conf
new file mode 100644
index 000000000000..dec1599ac01e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-canadian-aboriginal.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>iu</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Canadian Aboriginal</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Canadian Aboriginal</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-cherokee.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-cherokee.conf
new file mode 100644
index 000000000000..7a43df208553
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-cherokee.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>chr</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Cherokee</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Cherokee</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-devanagari.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-devanagari.conf
new file mode 100644
index 000000000000..934a6a93e6d1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-devanagari.conf
@@ -0,0 +1,319 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bh</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bho</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>brx</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>doi</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hi</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hne</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kok</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ks@devanagari</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mai</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mr</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ne</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sa</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sat</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sd@devanagari</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Devanagari</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bh</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bho</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>brx</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>doi</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hi</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hne</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kok</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ks@devanagari</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mai</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mr</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ne</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sa</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sat</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sd@devanagari</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-ethiopic.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-ethiopic.conf
new file mode 100644
index 000000000000..f1ddd4d74462
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-ethiopic.conf
@@ -0,0 +1,187 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>am</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>byn</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gez</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sid</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ti-er</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ti-et</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>tig</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>wal</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Ethiopic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>am</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>byn</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gez</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sid</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ti-er</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ti-et</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>tig</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>wal</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ethiopic</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gujarati.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gujarati.conf
new file mode 100644
index 000000000000..071e9d1f8682
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gujarati.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gu</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Gujarati</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Gujarati</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gu</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Gujarati</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gurmukhi.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gurmukhi.conf
new file mode 100644
index 000000000000..fb730c46b4c8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-gurmukhi.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>pa</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Gurmukhi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Gurmukhi</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-hebrew.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-hebrew.conf
new file mode 100644
index 000000000000..608f150e7549
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-hebrew.conf
@@ -0,0 +1,55 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>he</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Hebrew</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>yi</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Hebrew</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Hebrew</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>he</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Hebrew</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>yi</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Hebrew</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-kannada.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-kannada.conf
new file mode 100644
index 000000000000..d1a31be5c6d9
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-kannada.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kn</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Kannada</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Kannada</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kn</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Kannada</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-khmer.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-khmer.conf
new file mode 100644
index 000000000000..2b5c6a10be64
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-khmer.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>km</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Khmer</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Khmer</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>km</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Khmer</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-lao.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-lao.conf
new file mode 100644
index 000000000000..428e76c30577
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-lao.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>lo</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Lao</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Lao</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-oriya.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-oriya.conf
new file mode 100644
index 000000000000..41213cf0e6cc
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-oriya.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>or</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Oriya</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Oriya</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>or</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Oriya</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-sinhala.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-sinhala.conf
new file mode 100644
index 000000000000..7a3d24dc60d4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-sinhala.conf
@@ -0,0 +1,45 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>si</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sinhala</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Sinhala</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>si</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sinhala</string>
+    </edit>
+  </match>
+
+  <match>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <test name="lang">
+      <string>si</string>
+    </test>
+    <!-- Add Noto Sans Sinhala for monospace for workaround -->
+    <edit name="family" mode="append">
+      <string>Noto Sans Sinhala</string>
+    </edit>
+  </match>
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-tamil.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-tamil.conf
new file mode 100644
index 000000000000..67c2106e4d25
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-tamil.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ta</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tamil</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tamil</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ta</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tamil</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-telugu.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-telugu.conf
new file mode 100644
index 000000000000..2e5c19f58edf
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-telugu.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>te</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Telugu</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Telugu</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>te</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Telugu</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thaana.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thaana.conf
new file mode 100644
index 000000000000..8157aa64765e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thaana.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>dv</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Thaana</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Thaana</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thai.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thai.conf
new file mode 100644
index 000000000000..9110d7d1324e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-sans-thai.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>th</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Thai</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Thai</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+  <match>
+    <test name="lang" compare="contains">
+      <string>th</string>
+    </test>
+    <test name="family">
+      <string>monospace</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Thai</string>
+    </edit>
+  </match>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-armenian.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-armenian.conf
new file mode 100644
index 000000000000..21c6a7077a47
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-armenian.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hy</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Armenian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Armenian</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-bengali.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-bengali.conf
new file mode 100644
index 000000000000..8911a5d23a80
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-bengali.conf
@@ -0,0 +1,44 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>as</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Bengali</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bn</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Bengali</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mni</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Bengali</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Bengali</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-devanagari.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-devanagari.conf
new file mode 100644
index 000000000000..ffa394962914
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-devanagari.conf
@@ -0,0 +1,165 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bh</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bho</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>brx</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>doi</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hi</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hne</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kok</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ks@devanagari</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mai</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mr</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ne</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sa</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sat</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sd@devanagari</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Devanagari</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Devanagari</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-ethiopic.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-ethiopic.conf
new file mode 100644
index 000000000000..0af80c2eefef
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-ethiopic.conf
@@ -0,0 +1,99 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>am</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>byn</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gez</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sid</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ti-er</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ti-et</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>tig</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>wal</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Ethiopic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Ethiopic</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gujarati.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gujarati.conf
new file mode 100644
index 000000000000..ecf266b85134
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gujarati.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gu</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Gujarati</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Gujarati</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gurmukhi.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gurmukhi.conf
new file mode 100644
index 000000000000..f7c4eb8b48e4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-gurmukhi.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>pa</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Gurmukhi</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Gurmukhi</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-kannada.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-kannada.conf
new file mode 100644
index 000000000000..d664c96c8a69
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-kannada.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kn</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Kannada</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Kannada</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-khmer.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-khmer.conf
new file mode 100644
index 000000000000..3e7890f7418c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-khmer.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>km</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Khmer</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Khmer</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-lao.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-lao.conf
new file mode 100644
index 000000000000..eec79ee6c9fa
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-lao.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>lo</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Lao</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Lao</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-oriya.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-oriya.conf
new file mode 100644
index 000000000000..980cf46cceb9
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-oriya.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>or</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Oriya</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Oriya</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-sinhala.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-sinhala.conf
new file mode 100644
index 000000000000..d463583ac2f7
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-sinhala.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>si</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Sinhala</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Sinhala</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-tamil.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-tamil.conf
new file mode 100644
index 000000000000..1da5420eb313
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-tamil.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ta</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Tamil</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Tamil</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-telugu.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-telugu.conf
new file mode 100644
index 000000000000..d6a97c3465b0
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-telugu.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>te</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Telugu</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Telugu</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-thai.conf b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-thai.conf
new file mode 100644
index 000000000000..5cfbe0248065
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/65-0-noto-serif-thai.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>th</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Thai</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Thai</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-nastaliq-urdu.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-nastaliq-urdu.conf
new file mode 100644
index 000000000000..5a31f7e8cdc4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-nastaliq-urdu.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ur</string>
+    </test>
+    <test name="family">
+      <string>cursive</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Nastaliq Urdu</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Nastaliq Urdu</family>
+    <default>
+      <family>cursive</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-balinese.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-balinese.conf
new file mode 100644
index 000000000000..043dcdff34bb
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-balinese.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ban</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Balinese</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Balinese</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-bamum.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-bamum.conf
new file mode 100644
index 000000000000..858be1627229
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-bamum.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bax</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bamum</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Bamum</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-batak.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-batak.conf
new file mode 100644
index 000000000000..9e809a12b3a3
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-batak.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bbc</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Batak</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Batak</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buginese.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buginese.conf
new file mode 100644
index 000000000000..9422a282561c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buginese.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bug</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Buginese</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Buginese</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buhid.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buhid.conf
new file mode 100644
index 000000000000..5a9c3bec0f82
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-buhid.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bku</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Buhid</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Buhid</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cham.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cham.conf
new file mode 100644
index 000000000000..b43377e621f8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cham.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>cjm</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Cham</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Cham</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-coptic.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-coptic.conf
new file mode 100644
index 000000000000..3795d7ff1b82
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-coptic.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>cop</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Coptic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Coptic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cuneiform.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cuneiform.conf
new file mode 100644
index 000000000000..59e4b9bf533c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-cuneiform.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>slv</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Cuneiform</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Cuneiform</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-gothic.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-gothic.conf
new file mode 100644
index 000000000000..a3da67d74362
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-gothic.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>got</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Gothic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Gothic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-hanunoo.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-hanunoo.conf
new file mode 100644
index 000000000000..5ae7287cd19e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-hanunoo.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hnn</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Hanunoo</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Hanunoo</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lao-looped.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lao-looped.conf
new file mode 100644
index 000000000000..19d2c365e115
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lao-looped.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>lo</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Lao Looped</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Lao Looped</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lepcha.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lepcha.conf
new file mode 100644
index 000000000000..f6395e2364e0
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-lepcha.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>lep</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Lepcha</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Lepcha</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-limbu.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-limbu.conf
new file mode 100644
index 000000000000..dd1f2f13abdb
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-limbu.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>lif</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Limbu</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Limbu</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-malayalam.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-malayalam.conf
new file mode 100644
index 000000000000..91311bc9181c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-malayalam.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ml</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Malayalam</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Malayalam</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-mongolian.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-mongolian.conf
new file mode 100644
index 000000000000..9764949f8df5
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-mongolian.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mn-cn</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Mongolian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Mongolian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-myanmar.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-myanmar.conf
new file mode 100644
index 000000000000..64a0beca33a9
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-myanmar.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>my</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Myanmar</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Myanmar</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-new-tai-lue.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-new-tai-lue.conf
new file mode 100644
index 000000000000..3b24149a8773
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-new-tai-lue.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>khb</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans New Tai Lue</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans New Tai Lue</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-nko.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-nko.conf
new file mode 100644
index 000000000000..1fdfec01e1f1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-nko.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>nqo</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans NKo</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans NKo</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-ogham.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-ogham.conf
new file mode 100644
index 000000000000..6837c6b177f4
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-ogham.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>pgl</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Ogham</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Ogham</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-rejang.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-rejang.conf
new file mode 100644
index 000000000000..e046e4f5581b
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-rejang.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>rej</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Rejang</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Rejang</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-runic.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-runic.conf
new file mode 100644
index 000000000000..80d2c5160438
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-runic.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gem</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Runic</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Runic</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-saurashtra.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-saurashtra.conf
new file mode 100644
index 000000000000..86f6212de5ba
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-saurashtra.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>saz</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Saurashtra</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Saurashtra</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-shavian.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-shavian.conf
new file mode 100644
index 000000000000..1eaa45960af0
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-shavian.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>en@shaw</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Shavian</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Shavian</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-sunuwar.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-sunuwar.conf
new file mode 100644
index 000000000000..91fdc837e656
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-sunuwar.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>suz</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sunuwar</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Sunuwar</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-eastern.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-eastern.conf
new file mode 100644
index 000000000000..d375680939b1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-eastern.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>syr</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Syriac Eastern</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Syriac Eastern</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-western.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-western.conf
new file mode 100644
index 000000000000..daafe2deb45e
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac-western.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>syr</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Syriac Western</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Syriac Western</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac.conf
new file mode 100644
index 000000000000..405b411ebd10
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-syriac.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>syr</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Syriac</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Syriac</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tagbanwa.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tagbanwa.conf
new file mode 100644
index 000000000000..e59fae5b4627
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tagbanwa.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>twb</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tagbanwa</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tagbanwa</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tamil-supplement.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tamil-supplement.conf
new file mode 100644
index 000000000000..f5ce98e0fc34
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tamil-supplement.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ta</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tamil Supplement</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tamil Supplement</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-thai-looped.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-thai-looped.conf
new file mode 100644
index 000000000000..c5b1ad519d16
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-thai-looped.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>th</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Thai Looped</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Thai Looped</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-adrar.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-adrar.conf
new file mode 100644
index 000000000000..cfe2887d1796
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-adrar.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Adrar</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Adrar</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-agraw-imazighen.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-agraw-imazighen.conf
new file mode 100644
index 000000000000..1c8778c1c1e1
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-agraw-imazighen.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Agraw Imazighen</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Agraw Imazighen</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ahaggar.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ahaggar.conf
new file mode 100644
index 000000000000..70eec0a649ef
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ahaggar.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Ahaggar</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Ahaggar</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-air.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-air.conf
new file mode 100644
index 000000000000..3911f99e4025
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-air.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Air</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Air</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-apt.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-apt.conf
new file mode 100644
index 000000000000..308200c5ca6d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-apt.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh APT</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh APT</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-azawagh.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-azawagh.conf
new file mode 100644
index 000000000000..20bc58684442
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-azawagh.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Azawagh</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Azawagh</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ghat.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ghat.conf
new file mode 100644
index 000000000000..1fcaa2d92dfd
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-ghat.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Ghat</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Ghat</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-hawad.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-hawad.conf
new file mode 100644
index 000000000000..ad6d87909bb3
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-hawad.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Hawad</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Hawad</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-rhissa-ixa.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-rhissa-ixa.conf
new file mode 100644
index 000000000000..f8d47623e002
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-rhissa-ixa.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Rhissa Ixa</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Rhissa Ixa</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-sil.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-sil.conf
new file mode 100644
index 000000000000..1cd97268792d
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-sil.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh SIL</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh SIL</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-tawellemmet.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-tawellemmet.conf
new file mode 100644
index 000000000000..368a61b518b2
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh-tawellemmet.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh Tawellemmet</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh Tawellemmet</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh.conf
new file mode 100644
index 000000000000..1533f6c09486
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-tifinagh.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ber-ma</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tifinagh</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tifinagh</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-vai.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-vai.conf
new file mode 100644
index 000000000000..31c4be799563
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-sans-vai.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>vai</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Vai</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Vai</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-balinese.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-balinese.conf
new file mode 100644
index 000000000000..7bdc3f520945
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-balinese.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ban</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Balinese</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Balinese</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-hebrew.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-hebrew.conf
new file mode 100644
index 000000000000..7256cf487015
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-hebrew.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>he</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Hebrew</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>yi</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Hebrew</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Hebrew</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-malayalam.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-malayalam.conf
new file mode 100644
index 000000000000..db3535ebf681
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-malayalam.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ml</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Malayalam</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Malayalam</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-myanmar.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-myanmar.conf
new file mode 100644
index 000000000000..97d0f3e7838a
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-myanmar.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>my</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Myanmar</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Myanmar</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-tibetan.conf b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-tibetan.conf
new file mode 100644
index 000000000000..8754b2a9984c
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/66-noto-serif-tibetan.conf
@@ -0,0 +1,33 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bo</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Tibetan</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>dz</string>
+    </test>
+    <test name="family">
+      <string>serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Serif Tibetan</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Serif Tibetan</family>
+    <default>
+      <family>serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-bengali-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-bengali-ui.conf
new file mode 100644
index 000000000000..715c2996f464
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-bengali-ui.conf
@@ -0,0 +1,44 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>as</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bn</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mni</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Bengali UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Bengali UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-devanagari-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-devanagari-ui.conf
new file mode 100644
index 000000000000..93ffddcf8841
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-devanagari-ui.conf
@@ -0,0 +1,165 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bh</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>bho</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>brx</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>doi</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hi</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>hne</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kok</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ks@devanagari</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mai</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>mr</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ne</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sa</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sat</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <match>
+    <test name="lang" compare="contains">
+      <string>sd@devanagari</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Devanagari UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Devanagari UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gujarati-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gujarati-ui.conf
new file mode 100644
index 000000000000..9829ab6788db
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gujarati-ui.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>gu</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Gujarati UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Gujarati UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gurmukhi-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gurmukhi-ui.conf
new file mode 100644
index 000000000000..74a6c507848f
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-gurmukhi-ui.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>pa</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Gurmukhi UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Gurmukhi UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-kannada-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-kannada-ui.conf
new file mode 100644
index 000000000000..bfd2078c0c99
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-kannada-ui.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>kn</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Kannada UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Kannada UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-malayalam-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-malayalam-ui.conf
new file mode 100644
index 000000000000..673296fd3ef0
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-malayalam-ui.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ml</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Malayalam UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Malayalam UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-nko-unjoined.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-nko-unjoined.conf
new file mode 100644
index 000000000000..66e17736c2c7
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-nko-unjoined.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>nqo</string>
+    </test>
+    <test name="family">
+      <string>sans-serif</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans NKo Unjoined</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans NKo Unjoined</family>
+    <default>
+      <family>sans-serif</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-sinhala-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-sinhala-ui.conf
new file mode 100644
index 000000000000..6c6b75bec3bb
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-sinhala-ui.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>si</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Sinhala UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Sinhala UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-tamil-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-tamil-ui.conf
new file mode 100644
index 000000000000..a24b9ea4e1b8
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-tamil-ui.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>ta</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Tamil UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Tamil UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-telugu-ui.conf b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-telugu-ui.conf
new file mode 100644
index 000000000000..7531d0afd092
--- /dev/null
+++ b/pkgs/by-name/no/noto-fonts/conf.d/67-noto-sans-telugu-ui.conf
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+<fontconfig>
+  <match>
+    <test name="lang" compare="contains">
+      <string>te</string>
+    </test>
+    <test name="family">
+      <string>system-ui</string>
+    </test>
+    <edit name="family" mode="prepend">
+      <string>Noto Sans Telugu UI</string>
+    </edit>
+  </match>
+  <alias>
+    <family>Noto Sans Telugu UI</family>
+    <default>
+      <family>system-ui</family>
+    </default>
+  </alias>
+
+</fontconfig>
diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index 122565091b40..9d3fdc6f4624 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -63,9 +63,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             install -m444 -Dt $out_font "$folder"unhinted/ttf/*.ttf
           fi
         done
+        install -Dm444 -t $out/etc/fonts/conf.d ${./conf.d}/*.conf
       ''
     else
       ''
+        mkdir -p $out/etc/fonts/conf.d
         for variant in ${lib.concatStringsSep " " _variants}; do
           if [[ -d fonts/"$variant"/unhinted/variable-ttf ]]; then
             install -m444 -Dt $out_font fonts/"$variant"/unhinted/variable-ttf/*.ttf
@@ -75,6 +77,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             install -m444 -Dt $out_font fonts/"$variant"/unhinted/ttf/*.ttf
           fi
         done
+        ${lib.concatMapStringsSep "\n" (
+          variant:
+          let
+            variantName = lib.toLower (lib.replaceStrings [ " " ] [ "-" ] variant);
+          in
+          ''
+            for cf in ${./conf.d}/*-${variantName}.conf; do
+              if [ -f "$cf" ]; then
+                install -Dm444 -t $out/etc/fonts/conf.d "$cf"
+              fi
+            done
+          ''
+        ) variants}
       ''
   )
   + ''
