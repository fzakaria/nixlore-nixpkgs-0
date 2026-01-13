From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 13 Jan 2026 12:09:31 +0000
Message-ID: <473846.c3743975950@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3743975950
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #473846

**Status**: 552/624 packages passed, 72 failed (57 pre-existing)

[Logs](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846_1/)

### ❌ Failed Packages (introduced by this PR)

| Package | Failed Step |
|---------|-------------|
| php82Packages.php-codesniffer | package |
| php83Packages.php-codesniffer | package |
| xine-ui | package |
| python314Packages.vbuild | package |
| apbs | package |
| rpcemu | package |
| php84Packages.php-codesniffer | package |
| brlcad | package |
| rootbar | package |
| cbconvert-gui | package |
| kapacitor | package |
| phylophlan | package |
| phpPackages.php-codesniffer | package |
| chiptrack | package |
| sc68 | package |

### ⚠️ Pre-existing Failures (false positives)

These packages also fail on the base branch (pre-existing issues).

| Package | Failed Step |
|---------|-------------|
| seabird | goModules |
| linuxPackages_xanmod_latest.virtualbox | src |
| dependency-track | fetchedMavenDeps |
| linuxPackages_zen.virtualbox | src |
| vscode-extensions.vscode-icons-team.vscode-icons | src |
| linuxKernel.packages.linux_6_12.virtualbox | src |
| linuxKernel.packages.linux_5_10.virtualbox | src |
| linuxKernel.packages.linux_6_1.virtualbox | src |
| php83Packages.cyclonedx-php-composer | vendor |
| linuxPackages_xanmod.virtualbox | src |
| linuxKernel.packages.linux_xanmod.virtualbox | src |
| plant-it | fetchedMavenDeps |
| wordpressPackages.plugins.so-clean-up-wp-seo | src |
| python314Packages.foundationdb | src |
| a2jmidid | src |
| jetbrains.idea-community-src | src |
| gol | fetchedMavenDeps |
| linuxKernel.packages.linux_xanmod_latest.virtualbox | src |
| jetbrains.pycharm-community | src |
| linuxPackages.virtualbox | src |
| linuxPackages_xanmod_stable.virtualbox | src |
| linuxPackages_lqx.virtualbox | src |
| jetbrains.idea-community | src |
| tika | fetchedMavenDeps |
| vatprism | fetchedMavenDeps |
| phpPackages.cyclonedx-php-composer | vendor |
| linuxKernel.packages.linux_xanmod_stable.virtualbox | src |
| linuxPackages_latest.virtualbox | src |
| go-away | goModules |
| paratest | composerVendor |
| python313Packages.openvino | src |
| jetbrains.idea-oss | src |
| python313Packages.foundationdb | src |
| open-pdf-sign | fetchedMavenDeps |
| libfilezilla | src |
| linuxKernel.packages.linux_zen.virtualbox | src |
| linuxKernel.packages.linux_lqx.virtualbox | src |
| linuxKernel.packages.linux_5_15.virtualbox | src |
| openllm | src |
| filezilla | src |
| python314Packages.openvino | src |
| exificient | fetchedMavenDeps |
| jetbrains.pycharm-oss | src |
| linuxKernel.packages.linux_6_12_hardened.virtualbox | src |
| linuxKernel.packages.linux_6_6.virtualbox | src |
| part-db | src |
| zxing | fetchedMavenDeps |
| php84Packages.cyclonedx-php-composer | vendor |
| linuxKernel.packages.linux_hardened.virtualbox | src |
| jetbrains.pycharm-community-src | src |
| wordpressPackages.plugins.lightbox-photoswipe | src |
| nzbhydra2 | fetchedMavenDeps |
| vscode-extensions.ms-vscode.js-debug | src |
| tabula-java | fetchedMavenDeps |
| php82Packages.cyclonedx-php-composer | vendor |
| pomerium | goModules |
| linuxKernel.packages.linux_6_18.virtualbox | src |

### Passing packages

552 packages passed
| Package | Steps Built |
|---------|-------------|
| sqlline | fetchedMavenDeps, package |
| haskellPackages.git-annex | src, package |
| gns3Packages.guiStable | src, package |
| pretty-php | composerVendor, package |
| gle | src, package |
| php83Packages.psalm | composerVendor, package |
| wordpressPackages.plugins.login-lockdown | src, package |
| wordpressPackages.plugins.embed-extended | src, package |
| fluffychat-web | pubcache, package |
| tiny-rdm | goModules, package |
| gephi | fetchedMavenDeps, package |
| linuxPackages_xanmod_latest.jool | src, package |
| python314Packages.pymonctl | src, package |
| incus | goModules, package |
| orthanc-plugin-dicomweb | src, package |
| php83Packages.php-cs-fixer | composerVendor, package |
| blastem | src, package |
| wordpressPackages.themes.twentytwentyfour | src, package |
| wordpressPackages.languages.fr_FR | src, package |
| dovecot-fts-flatcurve | src, package |
| gpt-box | pubcache, package |
| poetryPlugins.poetry-plugin-poeblix | src, package |
| linuxPackages_lqx.ecapture | goModules, package |
| timezonemap | src, package |
| vscode-extensions.Google.gemini-cli-vscode-ide-companion | src, package |
| linuxPackages.ecapture | goModules, package |
| python314Packages.home-assistant-chip-core | src, package |
| indicator-application-gtk3 | src, package |
| gocryptfs | goModules, package |
| nezha | goModules, package |
| linuxKernel.packages.linux_hardened.ecapture | goModules, package |
| msieve | src, package |
| wyoming-faster-whisper | src, package |
| bat-extras.batwatch | src, package |
| orthanc-framework | src, package |
| forge-mtg | fetchedMavenDeps, package |
| python314Packages.hatch-jupyter-builder | src, package |
| mangayomi | pubcache, package |
| prometheus-unbound-exporter | src, goModules, package |
| mpris-timer | goModules, package |
| nwg-look | goModules, package |
| wordpressPackages.plugins.jetpack-lite | src, package |
| global-platform-pro | fetchedMavenDeps, package |
| php83Packages.composer | composerVendor, package |
| snipe-it | composerVendor, package |
| php83Packages.composer-local-repo-plugin | vendor, package |
| mopidy-spotify | src, package |
| signal-desktop | pnpmDeps, package |
| mkgmap | src, package |
| php82Packages.composer-local-repo-plugin | vendor, package |
| git-ftp | src, package |
| bloodhound-ce | goModules, package |
| beam26Packages.livebook | mixFodDeps, package |
| python314Packages.alabaster | src, package |
| phpPackages.phan | composerRepository, package |
| phpPackages.composer-local-repo-plugin | vendor, package |
| python314Packages.urwid-satext | src, package |
| qtspim | src, package |
| commafeed | fetchedMavenDeps, package |
| plausible | mixFodDeps, package |
| trimmomatic | fetchedMavenDeps, package |
| wordpressPackages.plugins.static-mail-sender-configurator | src, package |
| vscode-extensions.rust-lang.rust-analyzer | src, package |
| php83Packages.phing | composerVendor, package |
| php84Packages.castor | composerVendor, package |
| finamp | pubcache, package |
| linuxKernel.packages.linux_xanmod.jool | src, package |
| davix-copy | src, package |
| beam27Packages.ex_doc | mixFodDeps, package |
| wordpressPackages.plugins.sqlite-database-integration | src, package |
| php82Packages.phing | composerVendor, package |
| pretix | src, npmDeps, package |
| linuxKernel.packages.linux_5_10.jool | src, package |
| xine-lib | src, package |
| lixPackageSets.git.nix-fast-build | src, package |
| interstellar | pubcache, package |
| python313Packages.home-assistant-chip-core | src, package |
| python314Packages.django_5 | src, package |
| linuxPackages_xanmod_latest.ecapture | goModules, package |
| linuxKernel.packages.linux_5_15.ecapture | goModules, package |
| wordpressPackages.plugins.wp-fail2ban | src, package |
| diffnav | src, goModules, package |
| nwg-drawer | goModules, package |
| mopidyPackages.mopidy-spotify | src, package |
| python313Packages.tensorflow-probability | src, package |
| pdfsandwich | src, package |
| kubernetes-helmPlugins.helm-dt | src, goModules, package |
| ipinfo | src, package |
| nagiosPlugins.check_mssql_health | src, package |
| cryptomator-cli | fetchedMavenDeps, package |
| commitlint-rs | src, cargoDeps, package |
| sportstracker | fetchedMavenDeps, package |
| davis | composerVendor, package |
| davs2 | src, package |
| python313Packages.django_5_2 | src, package |
| chatzone-desktop | src, package |
| evolve-core | pubcache, package |
| s3proxy | fetchedMavenDeps, package |
| jaxodraw | src, fetchedMavenDeps, package |
| phpPackages.phpmd | composerVendor, package |
| java-language-server | fetchedMavenDeps, package |
| mlmmj | src, package |
| linuxKernel.packages.linux_6_1.jool | src, package |
| mvnd | fetchedMavenDeps, package |
| outfly | src, cargoDeps, package |
| python313Packages.cle | src, package |
| conduktor-ctl | src, goModules, package |
| ov | goModules, package |
| megabasterd | fetchedMavenDeps, package |
| php84Packages.php-cs-fixer | composerVendor, package |
| simulide | src, package |
| yubioath-flutter | pubcache, package |
| wordpressPackages.themes.twentynineteen | src, package |
| gonic | goModules, package |
| pdfsam-basic | fetchedMavenDeps, package |
| wordpressPackages.plugins.disable-xml-rpc | src, package |
| linuxPackages_xanmod_stable.ecapture | goModules, package |
| wordpressPackages.themes.twentytwenty | src, package |
| php82Packages.phive | composerVendor, package |
| wordpressPackages.themes.twentytwentyfive | src, package |
| apksigner | src, package |
| cryptomator | fetchedMavenDeps, package |
| picocrypt-ng | goModules, package |
| python313Packages.pyparser | src, package |
| php84Packages.phive | composerVendor, package |
| coyim | goModules, package |
| incus-lts | goModules, package |
| python313Packages.marqo | src, package |
| wordpressPackages.plugins.hkdev-maintenance-mode | src, package |
| jsign | fetchedMavenDeps, package |
| phpunit | composerVendor, package |
| tests.haskell.cabalSdist.localFromCabalSdist | src, package |
| firefly-iii-data-importer | composerRepository, package |
| gui-for-singbox | goModules, package |
| h2 | fetchedMavenDeps, package |
| rustdesk-flutter | pubcache, package |
| python313Packages.home-assistant-chip-clusters | src, package |
| kicad-unstable-small | src, package |
| sideswap | pubcache, package |
| wordpressPackages.plugins.wp-swiper | src, package |
| linuxKernel.packages.linux_xanmod_stable.ecapture | goModules, package |
| beam28Packages.ex_doc | mixFodDeps, package |
| mswatch | src, package |
| lixPackageSets.stable.nix-fast-build | src, package |
| wordpressPackages.plugins.cookie-notice | src, package |
| wordpressPackages.plugins.code-syntax-block | src, package |
| ecapture | goModules, package |
| polyglot | fetchedMavenDeps, package |
| legends-of-equestria | src, package |
| prometheus-consul-exporter | src, goModules, package |
| sbclPackages.cl-liballegro-nuklear | src, package |
| oneanime | pubcache, package |
| fluffychat | pubcache, package |
| linuxKernel.packages.linux_xanmod_latest.ecapture | goModules, package |
| k3s_1_32 | goModules, package |
| phpPackages.psalm | composerVendor, package |
| linuxKernel.packages.linux_5_15.jool | src, package |
| libloot | src, package |
| linuxKernel.packages.linux_xanmod.ecapture | goModules, package |
| php84Packages.phan | composerRepository, package |
| firezone-server-domain | mixFodDeps, package |
| intiface-central | pubcache, package |
| ollama-rocm | goModules, package |
| srm | src, package |
| wordpressPackages.plugins.surge | src, package |
| yggdrasil-jumper | src, cargoDeps, package |
| php84Packages.phing | composerVendor, package |
| beam27Packages.livebook | mixFodDeps, package |
| jmc2obj | fetchedMavenDeps, package |
| kotlin-interactive-shell | fetchedMavenDeps, package |
| gns3Packages.guiPreview | src, package |
| gns3Packages.serverPreview | src, package |
| home-assistant-custom-components.versatile_thermostat | src, package |
| linuxPackages_zen.jool | src, package |
| distrobuilder | goModules, package |
| justbuild | src, package |
| php82Packages.composer | composerVendor, package |
| ex_doc | mixFodDeps, package |
| psysh | composerVendor, package |
| vscode-extensions.ms-vscode.js-debug-companion | src, package |
| python313Packages.pymonctl | src, package |
| linuxKernel.packages.linux_zen.jool | src, package |
| wordpressPackages.plugins.wp-import-export-lite | src, package |
| wordpressPackages.plugins.wp-fastest-cache | src, package |
| n98-magerun2 | composerVendor, package |
| phpPackages.grumphp | composerVendor, package |
| bookstack | composerVendor, package |
| python313Packages.urwid-satext | src, package |
| simulide_1_0_0 | src, package |
| wordpressPackages.plugins.simple-mastodon-verification | src, package |
| phpPackages.composer | composerVendor, package |
| libretrack | pubcache, package |
| flclash | pubcache, package |
| mariadb-connector-java | fetchedMavenDeps, package |
| octavePackages.geometry | src, package |
| proxypin | pubcache, package |
| python314Packages.pyparser | src, package |
| wordpressPackages.plugins.tc-custom-javascript | src, package |
| skyscraper | src, package |
| firezone-server-api | mixFodDeps, package |
| engelsystem | composerVendor, package |
| flet-client-flutter | pubcache, package |
| php82Packages.box | composerVendor, package |
| acme | src, package |
| linuxPackages_xanmod.ecapture | goModules, package |
| zitadel | goModules, package |
| linuxPackages_latest.ecapture | goModules, package |
| prometheus-sabnzbd-exporter | src, package |
| geteduroam | goModules, package |
| convertall | pubcache, package |
| mkgmap-splitter | src, package |
| jwm-settings-manager | src, package |
| nodeinfo | src, goModules, package |
| linuxKernel.packages.linux_lqx.jool | src, package |
| certificate-ripper | src, package |
| walker | goModules, package |
| linuxPackages_latest.jool | src, package |
| lixPackageSets.lix_2_93.nix-fast-build | src, package |
| onedriver | goModules, package |
| pixelfed | composerVendor, package |
| linuxKernel.packages.linux_6_18.jool | src, package |
| python313Packages.vbuild | src, package |
| piliplus | pubcache, package |
| wordpressPackages.plugins.breeze | src, package |
| php83Packages.phan | composerRepository, package |
| ags | goModules, package |
| xc3sprog | src, package |
| protoc-gen-elixir | mixFodDeps, package |
| nix-fast-build | src, package |
| tests.haskell.cabalSdist.localPatchedFromCabalSdist | src, package |
| php83Packages.phive | composerVendor, package |
| siyuan | goModules, package |
| xavs | src, package |
| gopeed | pubcache, package |
| sparrow | src, package |
| venera | pubcache, package |
| yubikey-agent | goModules, package |
| quickgui | pubcache, package |
| quark-goldleaf | fetchedMavenDeps, package |
| alisthelper | pubcache, package |
| yabridgectl | src, cargoDeps, package |
| dissent | goModules, package |
| lexical | mixFodDeps, package |
| matrix-synapse-plugins.matrix-synapse-s3-storage-provider | src, package |
| wordpressPackages.plugins.wp-gdpr-compliance | src, package |
| php84Packages.phpinsights | composerVendor, package |
| arch-install-scripts | src, package |
| linuxPackages_xanmod_stable.jool | src, package |
| nwg-dock-hyprland | goModules, package |
| kicad-testing-small | src, package |
| kicad-small | src, package |
| dcs | goModules, package |
| python314Packages.onnxruntime | src, package |
| sly | pubcache, package |
| clickup | src, package |
| docker-sbom | goModules, package |
| lixPackageSets.latest.nix-fast-build | src, package |
| plant-it-frontend | pubcache, package |
| kicad-testing | src, package |
| wordpressPackages.languages.ru_RU | src, package |
| wordpressPackages.plugins.wpforms-lite | src, package |
| aws-shell | src, package |
| ktfmt | fetchedMavenDeps, package |
| php84Packages.phpmd | composerVendor, package |
| liquidsoap | src, package |
| python313Packages.sat-tmp | src, package |
| tts-mod-vault | pubcache, package |
| digital | fetchedMavenDeps, package |
| python313Packages.pywinbox | src, package |
| php82Packages.phan | composerRepository, package |
| wahay | goModules, package |
| perses | goModules, package |
| php83Packages.phpstan | composerVendor, package |
| wordpressPackages.plugins.antispam-bee | src, package |
| sonarlint-ls | fetchedMavenDeps, package |
| k3s_1_34 | goModules, package |
| fosrl-gerbil | goModules, package |
| wordpressPackages.languages.ro_RO | src, package |
| python314Packages.pykakasi | src, package |
| localsend | pubcache, package |
| python313Packages.alabaster | src, package |
| phpPackages.phing | composerVendor, package |
| threema-desktop | src, npmDeps, package |
| libreoffice-collabora | src, package |
| php82Packages.phpstan | composerVendor, package |
| recon | pubcache, package |
| prometheus-imap-mailstat-exporter | src, goModules, package |
| dgoss | src, package |
| wordpressPackages.plugins.simple-login-captcha | src, package |
| appdaemon | src, package |
| gg-scm | goModules, package |
| anytype-heart | goModules, package |
| jool-cli | src, package |
| safe-rm | src, cargoDeps, package |
| domination | src, package |
| bat-extras.batgrep | src, package |
| octavePackages.bim | src, package |
| linuxKernel.packages.linux_5_10.ecapture | goModules, package |
| gns3Packages.serverStable | src, package |
| linuxKernel.packages.linux_zen.ecapture | goModules, package |
| python313Packages.ewmhlib | src, package |
| gns3-server | src, package |
| npm-check-updates | src, npmDeps, package |
| simulide_0_4_15 | src, package |
| sonic-pi | mixFodDeps, package |
| phpPackages.castor | composerVendor, package |
| agorakit | composerVendor, package |
| beam26Packages.ex_doc | mixFodDeps, package |
| urlfinder | src, goModules, package |
| wordpressPackages.languages.de_DE | src, package |
| wordpressPackages.plugins.hello-dolly | src, package |
| runelite | fetchedMavenDeps, package |
| fishPlugins.plugin-git | src, package |
| spot | src, cargoDeps, package |
| wordpressPackages.plugins.wp-mail-smtp | src, package |
| obs-studio-plugins.obs-advanced-masks | src, package |
| baikal | composerVendor, package |
| pied | pubcache, package |
| zxfer | src, package |
| openapi-generator-cli | fetchedMavenDeps, package |
| movim | composerVendor, package |
| jhentai | pubcache, package |
| wordpressPackages.plugins.async-javascript | src, package |
| fishPlugins.spark | src, package |
| vscode-extensions.prettier.prettier-vscode | src, package |
| python313Packages.ruamel-yaml-clib | src, package |
| splix | src, package |
| eget | goModules, package |
| python313Packages.pykakasi | src, package |
| wordpressPackages.plugins.worker | src, package |
| windsend | pubcache, package |
| linuxKernel.packages.linux_6_6.jool | src, package |
| bytecode-viewer | fetchedMavenDeps, package |
| nwg-menu | goModules, package |
| cns11643-kai | src, package |
| k3s_1_33 | goModules, package |
| php82Packages.grumphp | composerVendor, package |
| phpPackages.phpstan | composerVendor, package |
| linuxKernel.packages.linux_6_12_hardened.jool | src, package |
| netpbm | src, package |
| imgproxy | goModules, package |
| python314Packages.sat-tmp | src, package |
| shadershark | src, package |
| tests.haskell.cabalSdist.hercules-ci-cnix-store | src, package |
| invidtui | goModules, package |
| slipstream | fetchedMavenDeps, package |
| flarum | composerVendor, package |
| phpPackages.phive | composerVendor, package |
| satyrographos | src, package |
| jugglinglab | fetchedMavenDeps, package |
| xlife | src, package |
| didder | goModules, package |
| schemaspy | fetchedMavenDeps, package |
| gui-for-clash | goModules, package |
| git-annex | src, package |
| moc | src, package |
| bisq2 | src, package |
| nagiosPlugins.check_ups_health | src, package |
| wordpressPackages.plugins.wp-statistics | src, package |
| php82Packages.phpmd | composerVendor, package |
| firefly-iii | composerVendor, package |
| linuxPackages_lqx.jool | src, package |
| linuxKernel.packages.linux_xanmod_stable.jool | src, package |
| codd | src, package |
| wordpressPackages.plugins.webp-express | src, package |
| simulide_1_1_0 | src, package |
| php84Packages.grumphp | composerVendor, package |
| nagiosPlugins.check_nwc_health | src, package |
| python313Packages.hatch-jupyter-builder | src, package |
| python314Packages.home-assistant-chip-clusters | src, package |
| vinegar | goModules, package |
| tcld | src, goModules, package |
| jellyflix | pubcache, package |
| wordpressPackages.plugins.hcaptcha-for-forms-and-more | src, package |
| yq-go | goModules, package |
| firezone-server | mixFodDeps, package |
| protege | fetchedMavenDeps, package |
| butterfly | pubcache, package |
| wordpressPackages.themes.twentytwentyone | src, package |
| kazumi | pubcache, package |
| phel | composerVendor, package |
| ytdownloader | npmDeps, package |
| mmj2 | fetchedMavenDeps, package |
| linuxKernel.packages.linux_6_12_hardened.ecapture | goModules, package |
| python313Packages.miniaudio | src, package |
| mplayer | src, package |
| wordpressPackages.plugins.akismet | src, package |
| firezone-server-web | mixFodDeps, package |
| python314Packages.cle | src, package |
| mhabit | pubcache, package |
| wordpressPackages.plugins.jetpack | src, package |
| kicad-unstable | src, package |
| xflr5 | src, package |
| php82Packages.php-parallel-lint | composerVendor, package |
| vscode-extensions.ms-vscode.vscode-js-profile-table | src, package |
| php82Packages.castor | composerVendor, package |
| wordpressPackages.plugins.co-authors-plus | src, package |
| pdepend | composerVendor, package |
| sonar-scanner-cli-minimal | fetchedMavenDeps, package |
| composer-require-checker | composerVendor, package |
| unfs3 | src, package |
| lemminx | fetchedMavenDeps, package |
| nodePackages.npm-check-updates | src, npmDeps, package |
| firmware-updater | pubcache, package |
| phpdocumentor | composerVendor, package |
| apx | goModules, package |
| linuxKernel.packages.linux_hardened.jool | src, package |
| php83Packages.phpmd | composerVendor, package |
| ocaml-pds | src, package |
| python314Packages.django | src, package |
| php83Packages.box | composerVendor, package |
| scenebuilder | fetchedMavenDeps, package |
| ente-auth | pubcache, package |
| python313Packages.spacy-lookups-data | src, package |
| xavs2 | src, package |
| paisa | goModules, package |
| server-box | pubcache, package |
| bluebubbles | pubcache, package |
| k3s | goModules, package |
| linuxKernel.packages.linux_6_12.jool | src, package |
| orthanc | src, package |
| python314Packages.pywinbox | src, package |
| multiplex | goModules, package |
| fop | fetchedMavenDeps, package |
| bat-extras.batdiff | src, package |
| onyx | pubcache, package |
| package-version-server | src, cargoDeps, package |
| phpPackages.box | composerVendor, package |
| wordpressPackages.themes.twentytwentytwo | src, package |
| wordpressPackages.plugins.gutenberg | src, package |
| xspim | src, package |
| nwg-bar | goModules, package |
| php83Packages.phpinsights | composerVendor, package |
| linuxKernel.packages.linux_xanmod_latest.jool | src, package |
| postfixadmin | composerVendor, package |
| datadog-process-agent | goModules, package |
| cwtch-ui | pubcache, package |
| cratedb | fetchedMavenDeps, package |
| drupal | composerVendor, package |
| linuxKernel.packages.linux_6_1.ecapture | goModules, package |
| php84Packages.box | composerVendor, package |
| chatmcp | pubcache, package |
| php83Packages.grumphp | composerVendor, package |
| satisfactorymodmanager | goModules, package |
| datadog-agent | goModules, package |
| wyoming-openwakeword | src, package |
| linuxKernel.packages.linux_6_18.ecapture | goModules, package |
| wordpressPackages.plugins.merge-minify-refresh | src, package |
| wordpressPackages.plugins.wp-change-email-sender | src, package |
| next-ls | mixFodDeps, package |
| ncps | goModules, package |
| ns-usbloader | fetchedMavenDeps, package |
| buildpack | src, goModules, package |
| go-ios | goModules, package |
| wordpressPackages.plugins.webp-converter-for-media | src, package |
| wordpressPackages.plugins.wordpress-seo | src, package |
| php83Packages.php-parallel-lint | composerVendor, package |
| php82Packages.psalm | composerVendor, package |
| dbus-test-runner | src, package |
| wordpressPackages.themes.twentytwentythree | src, package |
| yabridge | src, package |
| kimai | composerVendor, package |
| bat-extras.batpipe | src, package |
| php83Packages.castor | composerVendor, package |
| nginx-doc | src, package |
| php84Packages.composer-local-repo-plugin | vendor, package |
| phpPackages.php-parallel-lint | composerVendor, package |
| soundalike | goModules, package |
| beam28Packages.livebook | mixFodDeps, package |
| sbclPackages.qlot-cli | src, package |
| linuxPackages_xanmod.jool | src, package |
| ctags | src, package |
| deployer | composerVendor, package |
| qarte | src, package |
| tests.haskell.cabalSdist.helloFromCabalSdist | src, package |
| phpPackages.phpinsights | composerVendor, package |
| foxtrotgps | src, package |
| python313Packages.django | src, package |
| grocy | composerVendor, package |
| python314Packages.django_5_2 | src, package |
| wordpressPackages.plugins.add-widget-after-content | src, package |
| wordpressPackages.plugins.wp-fail2ban-addon-contact-form-7 | src, package |
| linuxPackages.jool | src, package |
| jogger | src, cargoDeps, package |
| wox | goModules, package |
| picocrypt | goModules, package |
| bat-extras.prettybat | src, package |
| keybase | goModules, package |
| python314Packages.marqo | src, package |
| xwinwrap | src, package |
| php84Packages.psalm | composerVendor, package |
| ultrastar-manager | src, package |
| python314Packages.ruamel-yaml-clib | src, package |
| roave-backward-compatibility-check | composerVendor, package |
| joularjx | fetchedMavenDeps, package |
| wordpressPackages.plugins.wp-user-avatars | src, package |
| trayscale | goModules, package |
| linuxKernel.packages.linux_lqx.ecapture | goModules, package |
| musicpod | pubcache, package |
| simple-live-app | pubcache, package |
| verapdf | fetchedMavenDeps, package |
| laravel | composerVendor, package |
| linuxKernel.packages.linux_6_6.ecapture | goModules, package |
| saber | pubcache, package |
| filius | fetchedMavenDeps, package |
| gns3-gui | src, package |
| cached-nix-shell | src, cargoDeps, package |
| fnlfmt | src, package |
| nodePackages_latest.npm-check-updates | src, npmDeps, package |
| apgdiff | fetchedMavenDeps, package |
| linuxPackages_zen.ecapture | goModules, package |
| ivpn-service | goModules, package |
| enblend-enfuse | src, package |
| kicad | src, package |
| phpactor | composerVendor, package |
| python313Packages.django_5 | src, package |
| python314Packages.miniaudio | src, package |
| tclPackages.tkimg | src, package |
| php82Packages.php-cs-fixer | composerVendor, package |
| textidote | src, package |
| librenms | composerVendor, package |
| interlock | goModules, package |
| wordpressPackages.plugins.mailpoet | src, package |
| php82Packages.phpinsights | composerVendor, package |
| wordpressPackages.plugins.opengraph | src, package |
| bat-extras.batman | src, package |
| php84Packages.phpstan | composerVendor, package |
| linuxKernel.packages.linux_6_12.ecapture | goModules, package |
| clapper | src, package |
| python314Packages.ewmhlib | src, package |
| ymuse | goModules, package |
| php84Packages.composer | composerVendor, package |
| grafana | goModules, package |
| php84Packages.php-parallel-lint | composerVendor, package |
| pinchflat | mixFodDeps, package |
| voicevox | pnpmDeps, package |
| jol | fetchedMavenDeps, package |
| pest | composerVendor, package |
| i3status-rust | src, cargoDeps, package |
| sonar-scanner-cli | fetchedMavenDeps, package |
| vdhcoapp | npmDeps, package |
| davix | src, package |
| phpPackages.php-cs-fixer | composerVendor, package |
| python313Packages.onnxruntime | src, package |
| openrefine | fetchedMavenDeps, package |
| k3s_1_35 | goModules, package |
| python314Packages.nexusrpc | src, package |
| lixPackageSets.lix_2_94.nix-fast-build | src, package |
| robo | composerVendor, package |
| python313Packages.nexusrpc | src, package |
| apache-airflow | src, package |
| mathemagix | src, package |
