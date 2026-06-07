From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: pnpm 9 EOL
Date: Sun, 07 Jun 2026 22:25:52 +0000
Message-ID: <529285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529285
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 9.x reached upstream end-of-life on 2026-04-30 ([support schedule](https://endoflife.date/pnpm)). It tracks Node.js' release cadence and no longer receives updates, so we want to remove the `pnpm_9` package soon. The following packages still reference it and should migrate to newer pnpm version used upstream:

Its highly recommended to migrate to fetchPnpmDeps fetcherVersion=4 too along the way as those packages will require rebuilds anyway, see #494184

- [x] aonsoku (@autrimpo @genga898) https://github.com/NixOS/nixpkgs/pull/543259
- [x] artalk (@Moraxyc) https://github.com/NixOS/nixpkgs/pull/544878
- [x] autoprefixer (unmaintained) https://github.com/NixOS/nixpkgs/pull/531039
- [x] backrest (@iedame) https://github.com/NixOS/nixpkgs/pull/491229
- [x] bluesky-pds (@t4ccer @isabelroses) https://github.com/NixOS/nixpkgs/pull/539873
- [x] cargo-tauri.tests.hook — test-app (@getchoo @happysalada) https://github.com/NixOS/nixpkgs/pull/529642
- [x] clash-verge-rev (@HHR2020) https://github.com/NixOS/nixpkgs/pull/536515
- [x] daed (@oluceps) https://github.com/NixOS/nixpkgs/pull/540930
- [x] deltachat-desktop (@dotlambda) https://github.com/NixOS/nixpkgs/pull/529291
- [x] deltachat-tauri (@dotlambda) https://github.com/NixOS/nixpkgs/pull/529291
- [x] deadlock-mod-manager (@Mistyttm @schromp) https://github.com/NixOS/nixpkgs/pull/527745
- [x] dorion (@nyabinary @Aleksanaa @griffi-gh @getchoo) https://github.com/NixOS/nixpkgs/pull/537778
- [x] shelter (@bandithedoge) https://github.com/NixOS/nixpkgs/pull/538074
- [x] emmet-language-server (@gepbird) https://github.com/NixOS/nixpkgs/pull/530542
- [x] etherpad-lite (@erdnaxe @f2k1de) https://github.com/NixOS/nixpkgs/pull/544878
- [x] firezone-server (@oddlama @PatrickDaG) https://github.com/NixOS/nixpkgs/pull/544878
- [x] firezone-gui-client (@oddlama @PatrickDaG) https://github.com/NixOS/nixpkgs/pull/538653
- [x] flood (@azahi @thiagokokada @winterqt @ners) https://github.com/NixOS/nixpkgs/pull/529922
- [x] garage-webui (@griffi-gh) https://github.com/NixOS/nixpkgs/pull/534446
- [x] immich-kiosk (@tlvince) https://github.com/NixOS/nixpkgs/pull/537843
- [x] karakeep (@three) https://github.com/NixOS/nixpkgs/pull/548307
- [x] lemmy-ui (@happysalada @billewanick @georgyo) https://github.com/NixOS/nixpkgs/pull/535914
- [x] lessc (@lelgenio) https://github.com/NixOS/nixpkgs/pull/530129
- [x] meshtastic-web (@drupol) https://github.com/NixOS/nixpkgs/pull/529416
- [x] misskey (@feathecutie @eljamm @ethancedwards8 @phanirithvij @Prince213 @wegank) https://github.com/NixOS/nixpkgs/pull/527568
- [x] moonfire-nvr (unmaintained) https://github.com/NixOS/nixpkgs/pull/529701
- [x] n8n-nodes-evolution-api (@vitorpavani) https://github.com/NixOS/nixpkgs/pull/544878
- [ ] ocis (@xinyangli) https://github.com/NixOS/nixpkgs/pull/548482
- [x] opencloud (@christoph-heiss @K900) https://github.com/NixOS/nixpkgs/pull/529410
- [x] openspec (@kalbasit @superherointj) #529292 
- [x] overlayed (@Bot-wxt1221) https://github.com/NixOS/nixpkgs/pull/544878
- [x] parca (@brancz @metalmatze) https://github.com/NixOS/nixpkgs/pull/544878
- [x] pgrok (@nycodeghg) https://github.com/NixOS/nixpkgs/pull/535933
- [x] piped (@lucasew) https://github.com/NixOS/nixpkgs/pull/529330
- [x] porn-vault (@LuNeder) https://github.com/NixOS/nixpkgs/pull/529336
- [x] prettier (@l0b0 @S0AndS0) https://github.com/NixOS/nixpkgs/pull/529344
- [x] remark42 https://github.com/NixOS/nixpkgs/pull/540515
- [x] rmfakecloud (@pacien @martinetd) https://github.com/NixOS/nixpkgs/pull/524309
- [x] rquickshare (@PerchunPak @luftmensch-luftmensch @sarunint) https://github.com/NixOS/nixpkgs/pull/529495
- [x] serve (@Prince213) https://github.com/NixOS/nixpkgs/pull/530316
- [x] shadcn (@GetPsyched) https://github.com/NixOS/nixpkgs/pull/531201
- [x] sketchybar-app-font (@khaneliman) https://github.com/NixOS/nixpkgs/pull/529622
- [x] slimevr (@gale-username @loucass003) https://github.com/NixOS/nixpkgs/pull/529567
- [x] stylelint-lsp (@gepbird) https://github.com/NixOS/nixpkgs/pull/530554
- [x] synchrony (@pluiedev) https://github.com/NixOS/nixpkgs/pull/539518
- [x] syncyomi (@eriedaberrie @MiniHarinn) https://github.com/NixOS/nixpkgs/pull/529525
- [x] tabby-agent (unmaintained) https://github.com/NixOS/nixpkgs/pull/531047
- [x] tailwindcss-language-server (@happysalada) https://github.com/NixOS/nixpkgs/pull/531212
- [x] taler-wallet-core (@eljamm @ethancedwards8 @phanirithvij @Prince213 @wegank) https://github.com/NixOS/nixpkgs/pull/529956
- [x] taze (@xiaoxiangmoe) https://github.com/NixOS/nixpkgs/pull/529578
- [x] textlint (@natsukium) https://github.com/NixOS/nixpkgs/pull/535930
- [x] wealthfolio (@kilianar) https://github.com/NixOS/nixpkgs/pull/529411
- [x] wox (unmaintained) https://github.com/NixOS/nixpkgs/pull/533204
- [x] your_spotify (@PatrickDaG) https://github.com/NixOS/nixpkgs/pull/535633
- [x] zigbee2mqtt (@mweinelt) https://github.com/NixOS/nixpkgs/pull/529699
- [x] atomic-calendar-revive — home-assistant lovelace module (@mweinelt) https://github.com/NixOS/nixpkgs/pull/527384

Related: pnpm 8 EOL #529286, Node.js 20 EOL #515284

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529285
