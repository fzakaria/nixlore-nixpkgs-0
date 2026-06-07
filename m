From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peppercarrot-fonts: init at v1.0.0
Date: Sun, 07 Jun 2026 16:52:10 +0000
Message-ID: <464636.c4643316218@nixpkgs.nixlore.dev>
In-Reply-To: <464636@nixpkgs.nixlore.dev>
References: <464636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464636#issuecomment-4643316218
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to include a bunch of unrelated fonts, is this intentional?

```
[nix-shell:~/.cache/nixpkgs-review/pr-464636]$ fd . results/ -L -tf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/Combat.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/Dynalight.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/Handserah.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/NanumPen.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/Pecita.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/PepperCarrot.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/Risque.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/VAG-HandWritten.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/YanoneKaffeesatz-Bold.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/YanoneKaffeesatz-Light.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/YanoneKaffeesatz-Regular.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/YanoneKaffeesatz-Thin.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/opentype/linja-sike4.2.otf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Bandal.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Chilanka-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Coiny-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Combah.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/ComicSpice.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Cursivah.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DeevadHand-Bold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DeevadHand-Italic.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DeevadHand.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DroidKufi-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DrukaatieBurti-Bold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DrukaatieBurti-Demi.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DrukaatieBurti-Heavy.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DrukaatieBurti-Light.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/DrukaatieBurti.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Drukah.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Fondamento.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/GveretLevinAlefAlefAlef-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/IM-Fell-English-Italic.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/IM-Fell-English-SmallCaps.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/IM-Fell-English.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Kavivanar-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/LXGWMarkerGothic-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Lavi-Bold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Lavi-Italic.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Lavi.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Lobster-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Mikhak-Black.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Mikhak-Bold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Mikhak-Light.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Mikhak-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Mikhak-SemiBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Mikhak-Thin.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Mj_Talat.TTF
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Neucha.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-Black.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-Bold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-Condensed.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedBlack.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedExtraBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedExtraLight.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedLight.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedMedium.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedSemiBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-CondensedThin.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensed.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedBlack.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedExtraBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedExtraLight.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedLight.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedMedium.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedSemiBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraCondensedThin.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-ExtraLight.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-Light.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-Medium.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensed.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedBlack.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedExtraBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedExtraLight.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedLight.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedMedium.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedSemiBold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-SemiCondensedThin.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/NotoSansSinhala-Thin.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/PressStart2P.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/RuslanDisplay.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Suruma.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/XM Yermook.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/XP Vosta.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/XP VostaBd.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/XP Ziba.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/XP ZibaBd.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/XiaolaiSC-Regular.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/Yozai-Bold.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/ae_AlHor.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/ae_Tholoth.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/lohit_bn.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/rounded-mplus-1c-medium.ttf
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/wqy-microhei.ttc
results/peppercarrot-fonts-x86_64-linux/share/fonts/truetype/zbalermorna-manri.ttf
results/peppercarrot-fonts.webfont-x86_64-linux/share/fonts/woff2/Handserah.woff2
results/peppercarrot-fonts.webfont-x86_64-linux/share/fonts/woff2/PepperCarrot.woff2

[nix-shell:~/.cache/nixpkgs-review/pr-464636]$ nix-locate NotoSansSinhala
tor-browser.out                                 308,964 r /nix/store/l87fga28dhdrznaab0ax9cvz8szlr83r-tor-browser-15.0.8/share/tor-browser/fonts/NotoSansSinhala-Regular.ttf
noto-fonts.out                                  433,652 r /nix/store/m097rm9l7qw82v86f1b8xsa53qzi68g3-noto-fonts-2026.03.01/share/fonts/noto/NotoSansSinhala.ttf
mullvad-browser.out                             308,964 r /nix/store/nxi3jqhbqxlm6mhknqfcym40k4fqsy6v-mullvad-browser-15.0.8/share/mullvad-browser/fonts/NotoSansSinhala-Regular.ttf
```
