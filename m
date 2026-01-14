From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 14 Jan 2026 01:07:33 +0000
Message-ID: <473846.c3747217348@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3747217348
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #473846

**Status**: 547/624 packages passed, 77 failed (76 pre-existing)

Failed Packages (introduced by this PR) - 1 packages
| Package | Failed Step | Log |
|---------|-------------|-----|
| libfilezilla | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/libfilezilla.src.log) |

Pre-existing Failures (false positives) - 76 packages
These packages also fail on the base branch.

| Package | Failed Step | Log |
|---------|-------------|-----|
| php82Packages.php-codesniffer | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/php82Packages_php-codesniffer.package.log) |
| rootbar | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/rootbar.package.log) |
| sc68 | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/sc68.package.log) |
| php83Packages.php-codesniffer | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/php83Packages_php-codesniffer.package.log) |
| xine-ui | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/xine-ui.package.log) |
| rpcemu | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/rpcemu.package.log) |
| python314Packages.vbuild | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/python314Packages_vbuild.package.log) |
| phpPackages.php-codesniffer | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/phpPackages_php-codesniffer.package.log) |
| phylophlan | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/phylophlan.package.log) |
| kapacitor | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/kapacitor.package.log) |
| chiptrack | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/chiptrack.package.log) |
| brlcad | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/brlcad.package.log) |
| php84Packages.php-codesniffer | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/php84Packages_php-codesniffer.package.log) |
| apbs | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/apbs.package.log) |
| cbconvert-gui | package | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/cbconvert-gui.package.log) |
| php84Packages.cyclonedx-php-composer | vendor | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/php84Packages_cyclonedx-php-composer.vendor.log) |
| linuxKernel.packages.linux_6_6.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_6_6_virtualbox.src.log) |
| linuxPackages_xanmod_stable.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxPackages_xanmod_stable_virtualbox.src.log) |
| jetbrains.idea-community | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/jetbrains_idea-community.src.log) |
| python313Packages.foundationdb | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/python313Packages_foundationdb.src.log) |
| linuxKernel.packages.linux_6_12.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_6_12_virtualbox.src.log) |
| python313Packages.openvino | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/python313Packages_openvino.src.log) |
| jetbrains.pycharm-community-src | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/jetbrains_pycharm-community-src.src.log) |
| go-away | goModules | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/go-away.goModules.log) |
| libretrack | pubcache | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/libretrack.pubcache.log) |
| python314Packages.foundationdb | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/python314Packages_foundationdb.src.log) |
| phpPackages.cyclonedx-php-composer | vendor | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/phpPackages_cyclonedx-php-composer.vendor.log) |
| plant-it-frontend | pubcache | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/plant-it-frontend.pubcache.log) |
| wordpressPackages.plugins.lightbox-photoswipe | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/wordpressPackages_plugins_lightbox-photoswipe.src.log) |
| open-pdf-sign | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/open-pdf-sign.fetchedMavenDeps.log) |
| exificient | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/exificient.fetchedMavenDeps.log) |
| linuxKernel.packages.linux_xanmod.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_xanmod_virtualbox.src.log) |
| seabird | goModules | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/seabird.goModules.log) |
| nzbhydra2 | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/nzbhydra2.fetchedMavenDeps.log) |
| linuxKernel.packages.linux_5_15.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_5_15_virtualbox.src.log) |
| ente-auth | pubcache | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/ente-auth.pubcache.log) |
| paratest | composerVendor | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/paratest.composerVendor.log) |
| jetbrains.pycharm-oss | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/jetbrains_pycharm-oss.src.log) |
| linuxPackages.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxPackages_virtualbox.src.log) |
| tabula-java | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/tabula-java.fetchedMavenDeps.log) |
| linuxKernel.packages.linux_hardened.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_hardened_virtualbox.src.log) |
| linuxKernel.packages.linux_5_10.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_5_10_virtualbox.src.log) |
| python314Packages.openvino | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/python314Packages_openvino.src.log) |
| linuxKernel.packages.linux_zen.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_zen_virtualbox.src.log) |
| pomerium | goModules | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/pomerium.goModules.log) |
| zxing | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/zxing.fetchedMavenDeps.log) |
| linuxPackages_xanmod_latest.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxPackages_xanmod_latest_virtualbox.src.log) |
| linuxKernel.packages.linux_6_18.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_6_18_virtualbox.src.log) |
| vatprism | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/vatprism.fetchedMavenDeps.log) |
| jetbrains.idea-oss | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/jetbrains_idea-oss.src.log) |
| jetbrains.pycharm-community | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/jetbrains_pycharm-community.src.log) |
| php82Packages.cyclonedx-php-composer | vendor | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/php82Packages_cyclonedx-php-composer.vendor.log) |
| gol | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/gol.fetchedMavenDeps.log) |
| openllm | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/openllm.src.log) |
| sly | pubcache | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/sly.pubcache.log) |
| linuxPackages_xanmod.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxPackages_xanmod_virtualbox.src.log) |
| linuxKernel.packages.linux_6_1.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_6_1_virtualbox.src.log) |
| linuxPackages_zen.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxPackages_zen_virtualbox.src.log) |
| php83Packages.cyclonedx-php-composer | vendor | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/php83Packages_cyclonedx-php-composer.vendor.log) |
| fluffychat-web | pubcache | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/fluffychat-web.pubcache.log) |
| dependency-track | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/dependency-track.fetchedMavenDeps.log) |
| linuxKernel.packages.linux_lqx.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_lqx_virtualbox.src.log) |
| jetbrains.idea-community-src | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/jetbrains_idea-community-src.src.log) |
| linuxPackages_lqx.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxPackages_lqx_virtualbox.src.log) |
| filezilla | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/filezilla.src.log) |
| part-db | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/part-db.src.log) |
| linuxKernel.packages.linux_xanmod_stable.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_xanmod_stable_virtualbox.src.log) |
| a2jmidid | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/a2jmidid.src.log) |
| vscode-extensions.ms-vscode.js-debug | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/vscode-extensions_ms-vscode_js-debug.src.log) |
| wordpressPackages.plugins.so-clean-up-wp-seo | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/wordpressPackages_plugins_so-clean-up-wp-seo.src.log) |
| linuxPackages_latest.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxPackages_latest_virtualbox.src.log) |
| vscode-extensions.vscode-icons-team.vscode-icons | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/vscode-extensions_vscode-icons-team_vscode-icons.src.log) |
| linuxKernel.packages.linux_6_12_hardened.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_6_12_hardened_virtualbox.src.log) |
| linuxKernel.packages.linux_xanmod_latest.virtualbox | src | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/linuxKernel_packages_linux_xanmod_latest_virtualbox.src.log) |
| plant-it | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/plant-it.fetchedMavenDeps.log) |
| tika | fetchedMavenDeps | [log](https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846/tika.fetchedMavenDeps.log) |

547 packages passed
| Package | Steps Built |
|---------|-------------|
| python314Packages.nexusrpc | src, package |
| n98-magerun2 | composerVendor, package |
| phpPackages.php-parallel-lint | composerVendor, package |
| multiplex | goModules, package |
| gonic | goModules, package |
| yggdrasil-jumper | src, cargoDeps, package |
| srm | src, package |
| ncps | goModules, package |
| wordpressPackages.plugins.sqlite-database-integration | src, package |
| linuxKernel.packages.linux_6_12_hardened.ecapture | goModules, package |
| phpactor | composerVendor, package |
| simulide_1_1_0 | src, package |
| ktfmt | fetchedMavenDeps, package |
| paisa | goModules, package |
| prometheus-imap-mailstat-exporter | src, goModules, package |
| beam28Packages.ex_doc | mixFodDeps, package |
| textidote | src, package |
| windsend | pubcache, package |
| wordpressPackages.plugins.cookie-notice | src, package |
| distrobuilder | goModules, package |
| chatzone-desktop | src, package |
| agorakit | composerVendor, package |
| moc | src, package |
| python313Packages.pyparser | src, package |
| dbus-test-runner | src, package |
| firefly-iii-data-importer | composerRepository, package |
| sonar-scanner-cli | fetchedMavenDeps, package |
| mangayomi | pubcache, package |
| yubikey-agent | goModules, package |
| python314Packages.ruamel-yaml-clib | src, package |
| xavs2 | src, package |
| kicad | src, package |
| incus | goModules, package |
| xspim | src, package |
| ags | goModules, package |
| trimmomatic | fetchedMavenDeps, package |
| davs2 | src, package |
| pdfsandwich | src, package |
| quark-goldleaf | fetchedMavenDeps, package |
| python314Packages.pymonctl | src, package |
| roave-backward-compatibility-check | composerVendor, package |
| python314Packages.urwid-satext | src, package |
| python313Packages.cle | src, package |
| gg-scm | goModules, package |
| slipstream | fetchedMavenDeps, package |
| picocrypt-ng | goModules, package |
| phpunit | composerVendor, package |
| diffnav | src, goModules, package |
| linuxKernel.packages.linux_xanmod_latest.jool | src, package |
| apache-airflow | src, package |
| ivpn-service | goModules, package |
| fop | fetchedMavenDeps, package |
| evolve-core | pubcache, package |
| jaxodraw | src, fetchedMavenDeps, package |
| prometheus-sabnzbd-exporter | src, package |
| phpPackages.castor | composerVendor, package |
| indicator-application-gtk3 | src, package |
| jellyflix | pubcache, package |
| sonar-scanner-cli-minimal | fetchedMavenDeps, package |
| php82Packages.composer-local-repo-plugin | vendor, package |
| filius | fetchedMavenDeps, package |
| php84Packages.php-parallel-lint | composerVendor, package |
| cns11643-kai | src, package |
| gns3Packages.guiStable | src, package |
| php82Packages.php-cs-fixer | composerVendor, package |
| wyoming-faster-whisper | src, package |
| plausible | mixFodDeps, package |
| python313Packages.marqo | src, package |
| jsign | fetchedMavenDeps, package |
| orthanc-framework | src, package |
| php84Packages.composer | composerVendor, package |
| vscode-extensions.prettier.prettier-vscode | src, package |
| wordpressPackages.plugins.wp-statistics | src, package |
| lixPackageSets.latest.nix-fast-build | src, package |
| linuxKernel.packages.linux_zen.jool | src, package |
| wordpressPackages.plugins.worker | src, package |
| enblend-enfuse | src, package |
| mhabit | pubcache, package |
| legends-of-equestria | src, package |
| arch-install-scripts | src, package |
| python313Packages.sat-tmp | src, package |
| go-ios | goModules, package |
| lixPackageSets.lix_2_93.nix-fast-build | src, package |
| librenms | composerVendor, package |
| picocrypt | goModules, package |
| wordpressPackages.plugins.webp-express | src, package |
| ymuse | goModules, package |
| zxfer | src, package |
| sonarlint-ls | fetchedMavenDeps, package |
| dcs | goModules, package |
| nix-fast-build | src, package |
| h2 | fetchedMavenDeps, package |
| wordpressPackages.plugins.jetpack-lite | src, package |
| nwg-look | goModules, package |
| wordpressPackages.plugins.antispam-bee | src, package |
| php82Packages.box | composerVendor, package |
| jhentai | pubcache, package |
| gpt-box | pubcache, package |
| libloot | src, package |
| beam26Packages.livebook | mixFodDeps, package |
| bat-extras.prettybat | src, package |
| datadog-process-agent | goModules, package |
| beam27Packages.ex_doc | mixFodDeps, package |
| linuxPackages_xanmod_latest.jool | src, package |
| linuxPackages_xanmod_latest.ecapture | goModules, package |
| openapi-generator-cli | fetchedMavenDeps, package |
| wordpressPackages.plugins.wp-swiper | src, package |
| recon | pubcache, package |
| python313Packages.django_5_2 | src, package |
| xwinwrap | src, package |
| cached-nix-shell | src, cargoDeps, package |
| php84Packages.phan | composerRepository, package |
| flet-client-flutter | pubcache, package |
| convertall | pubcache, package |
| haskellPackages.git-annex | src, package |
| wordpressPackages.plugins.disable-xml-rpc | src, package |
| wordpressPackages.plugins.breeze | src, package |
| php83Packages.phan | composerRepository, package |
| wordpressPackages.themes.twentytwenty | src, package |
| php83Packages.psalm | composerVendor, package |
| mplayer | src, package |
| home-assistant-custom-components.versatile_thermostat | src, package |
| jmc2obj | fetchedMavenDeps, package |
| forge-mtg | fetchedMavenDeps, package |
| mkgmap | src, package |
| eget | goModules, package |
| pinchflat | mixFodDeps, package |
| phpPackages.grumphp | composerVendor, package |
| python314Packages.django | src, package |
| java-language-server | fetchedMavenDeps, package |
| protege | fetchedMavenDeps, package |
| runelite | fetchedMavenDeps, package |
| php83Packages.phpmd | composerVendor, package |
| imgproxy | goModules, package |
| skyscraper | src, package |
| engelsystem | composerVendor, package |
| wordpressPackages.plugins.co-authors-plus | src, package |
| trayscale | goModules, package |
| threema-desktop | src, npmDeps, package |
| jogger | src, cargoDeps, package |
| polyglot | fetchedMavenDeps, package |
| phpPackages.phan | composerRepository, package |
| php83Packages.phpinsights | composerVendor, package |
| drupal | composerVendor, package |
| dissent | goModules, package |
| tts-mod-vault | pubcache, package |
| php82Packages.grumphp | composerVendor, package |
| beam27Packages.livebook | mixFodDeps, package |
| poetryPlugins.poetry-plugin-poeblix | src, package |
| wordpressPackages.plugins.wp-gdpr-compliance | src, package |
| octavePackages.geometry | src, package |
| wordpressPackages.languages.de_DE | src, package |
| python314Packages.alabaster | src, package |
| linuxKernel.packages.linux_5_10.jool | src, package |
| wordpressPackages.plugins.wp-mail-smtp | src, package |
| blastem | src, package |
| wyoming-openwakeword | src, package |
| python314Packages.marqo | src, package |
| vscode-extensions.ms-vscode.vscode-js-profile-table | src, package |
| k3s_1_33 | goModules, package |
| commafeed | fetchedMavenDeps, package |
| linuxPackages.ecapture | goModules, package |
| linuxKernel.packages.linux_6_1.ecapture | goModules, package |
| pdepend | composerVendor, package |
| pest | composerVendor, package |
| phpPackages.composer-local-repo-plugin | vendor, package |
| safe-rm | src, cargoDeps, package |
| clickup | src, package |
| laravel | composerVendor, package |
| next-ls | mixFodDeps, package |
| xflr5 | src, package |
| php82Packages.phing | composerVendor, package |
| walker | goModules, package |
| acme | src, package |
| xc3sprog | src, package |
| ctags | src, package |
| php82Packages.psalm | composerVendor, package |
| python313Packages.home-assistant-chip-clusters | src, package |
| kicad-unstable-small | src, package |
| nginx-doc | src, package |
| snipe-it | composerVendor, package |
| alisthelper | pubcache, package |
| docker-sbom | goModules, package |
| linuxKernel.packages.linux_hardened.ecapture | goModules, package |
| buildpack | src, goModules, package |
| onyx | pubcache, package |
| vscode-extensions.Google.gemini-cli-vscode-ide-companion | src, package |
| siyuan | goModules, package |
| proxypin | pubcache, package |
| verapdf | fetchedMavenDeps, package |
| deployer | composerVendor, package |
| linuxPackages.jool | src, package |
| gns3Packages.serverStable | src, package |
| wordpressPackages.plugins.tc-custom-javascript | src, package |
| composer-require-checker | composerVendor, package |
| wordpressPackages.plugins.embed-extended | src, package |
| fishPlugins.plugin-git | src, package |
| yabridgectl | src, cargoDeps, package |
| phpdocumentor | composerVendor, package |
| wordpressPackages.plugins.webp-converter-for-media | src, package |
| wordpressPackages.plugins.simple-mastodon-verification | src, package |
| kicad-testing | src, package |
| php84Packages.grumphp | composerVendor, package |
| python313Packages.ewmhlib | src, package |
| lexical | mixFodDeps, package |
| python314Packages.sat-tmp | src, package |
| python314Packages.home-assistant-chip-clusters | src, package |
| python314Packages.cle | src, package |
| sbclPackages.cl-liballegro-nuklear | src, package |
| mopidy-spotify | src, package |
| tiny-rdm | goModules, package |
| unfs3 | src, package |
| apksigner | src, package |
| rustdesk-flutter | pubcache, package |
| php82Packages.php-parallel-lint | composerVendor, package |
| tests.haskell.cabalSdist.hercules-ci-cnix-store | src, package |
| jool-cli | src, package |
| firmware-updater | pubcache, package |
| wordpressPackages.plugins.jetpack | src, package |
| fluffychat | pubcache, package |
| php83Packages.castor | composerVendor, package |
| wordpressPackages.plugins.wpforms-lite | src, package |
| pdfsam-basic | fetchedMavenDeps, package |
| bookstack | composerVendor, package |
| orthanc-plugin-dicomweb | src, package |
| python314Packages.ewmhlib | src, package |
| foxtrotgps | src, package |
| simulide | src, package |
| xavs | src, package |
| protoc-gen-elixir | mixFodDeps, package |
| vscode-extensions.rust-lang.rust-analyzer | src, package |
| python313Packages.pykakasi | src, package |
| sparrow | src, package |
| beam28Packages.livebook | mixFodDeps, package |
| php83Packages.composer | composerVendor, package |
| nwg-dock-hyprland | goModules, package |
| scenebuilder | fetchedMavenDeps, package |
| digital | fetchedMavenDeps, package |
| ns-usbloader | fetchedMavenDeps, package |
| invidtui | goModules, package |
| bluebubbles | pubcache, package |
| certificate-ripper | src, package |
| wordpressPackages.languages.ru_RU | src, package |
| php82Packages.phan | composerRepository, package |
| php83Packages.phive | composerVendor, package |
| linuxKernel.packages.linux_xanmod_stable.jool | src, package |
| wordpressPackages.plugins.wp-fastest-cache | src, package |
| davis | composerVendor, package |
| gns3-gui | src, package |
| bloodhound-ce | goModules, package |
| tclPackages.tkimg | src, package |
| mpris-timer | goModules, package |
| global-platform-pro | fetchedMavenDeps, package |
| mlmmj | src, package |
| wordpressPackages.languages.ro_RO | src, package |
| grocy | composerVendor, package |
| interlock | goModules, package |
| gui-for-clash | goModules, package |
| ultrastar-manager | src, package |
| sonic-pi | mixFodDeps, package |
| satisfactorymodmanager | goModules, package |
| fosrl-gerbil | goModules, package |
| tests.haskell.cabalSdist.localPatchedFromCabalSdist | src, package |
| didder | goModules, package |
| zitadel | goModules, package |
| linuxPackages_zen.jool | src, package |
| intiface-central | pubcache, package |
| firefly-iii | composerVendor, package |
| mkgmap-splitter | src, package |
| nagiosPlugins.check_nwc_health | src, package |
| finamp | pubcache, package |
| wordpressPackages.themes.twentytwentyfour | src, package |
| postfixadmin | composerVendor, package |
| linuxKernel.packages.linux_6_6.jool | src, package |
| bat-extras.batpipe | src, package |
| k3s_1_32 | goModules, package |
| python313Packages.hatch-jupyter-builder | src, package |
| php83Packages.php-parallel-lint | composerVendor, package |
| piliplus | pubcache, package |
| orthanc | src, package |
| baikal | composerVendor, package |
| php84Packages.php-cs-fixer | composerVendor, package |
| kazumi | pubcache, package |
| k3s_1_34 | goModules, package |
| openrefine | fetchedMavenDeps, package |
| php82Packages.phive | composerVendor, package |
| aws-shell | src, package |
| php82Packages.phpinsights | composerVendor, package |
| python314Packages.onnxruntime | src, package |
| git-annex | src, package |
| gui-for-singbox | goModules, package |
| prometheus-unbound-exporter | src, goModules, package |
| python313Packages.urwid-satext | src, package |
| ipinfo | src, package |
| linuxKernel.packages.linux_6_1.jool | src, package |
| clapper | src, package |
| coyim | goModules, package |
| php83Packages.box | composerVendor, package |
| linuxPackages_latest.ecapture | goModules, package |
| phpPackages.phing | composerVendor, package |
| wordpressPackages.themes.twentytwentythree | src, package |
| xine-lib | src, package |
| tests.haskell.cabalSdist.localFromCabalSdist | src, package |
| php82Packages.composer | composerVendor, package |
| python313Packages.django_5 | src, package |
| kotlin-interactive-shell | fetchedMavenDeps, package |
| wordpressPackages.plugins.login-lockdown | src, package |
| jugglinglab | fetchedMavenDeps, package |
| linuxPackages_xanmod.ecapture | goModules, package |
| phpPackages.php-cs-fixer | composerVendor, package |
| tcld | src, goModules, package |
| wordpressPackages.themes.twentytwentyone | src, package |
| mswatch | src, package |
| flclash | pubcache, package |
| linuxKernel.packages.linux_6_6.ecapture | goModules, package |
| yq-go | goModules, package |
| php84Packages.psalm | composerVendor, package |
| bisq2 | src, package |
| nodeinfo | src, goModules, package |
| dovecot-fts-flatcurve | src, package |
| cryptomator | fetchedMavenDeps, package |
| python313Packages.pywinbox | src, package |
| phpPackages.phpinsights | composerVendor, package |
| wordpressPackages.plugins.async-javascript | src, package |
| linuxKernel.packages.linux_xanmod_latest.ecapture | goModules, package |
| linuxPackages_zen.ecapture | goModules, package |
| sbclPackages.qlot-cli | src, package |
| dgoss | src, package |
| signal-desktop | pnpmDeps, package |
| davix-copy | src, package |
| satyrographos | src, package |
| geteduroam | goModules, package |
| linuxKernel.packages.linux_xanmod_stable.ecapture | goModules, package |
| phpPackages.phpmd | composerVendor, package |
| obs-studio-plugins.obs-advanced-masks | src, package |
| vscode-extensions.ms-vscode.js-debug-companion | src, package |
| wordpressPackages.themes.twentytwentyfive | src, package |
| wordpressPackages.plugins.mailpoet | src, package |
| qtspim | src, package |
| incus-lts | goModules, package |
| linuxPackages_latest.jool | src, package |
| phpPackages.box | composerVendor, package |
| urlfinder | src, goModules, package |
| datadog-agent | goModules, package |
| php84Packages.phpinsights | composerVendor, package |
| linuxKernel.packages.linux_6_18.ecapture | goModules, package |
| ytdownloader | npmDeps, package |
| justbuild | src, package |
| voicevox | pnpmDeps, package |
| bytecode-viewer | fetchedMavenDeps, package |
| bat-extras.batgrep | src, package |
| npm-check-updates | src, npmDeps, package |
| python313Packages.onnxruntime | src, package |
| nodePackages_latest.npm-check-updates | src, npmDeps, package |
| wordpressPackages.languages.fr_FR | src, package |
| linuxKernel.packages.linux_5_15.ecapture | goModules, package |
| python314Packages.pykakasi | src, package |
| yubioath-flutter | pubcache, package |
| xlife | src, package |
| pixelfed | composerVendor, package |
| conduktor-ctl | src, goModules, package |
| s3proxy | fetchedMavenDeps, package |
| wordpressPackages.plugins.code-syntax-block | src, package |
| python313Packages.nexusrpc | src, package |
| firezone-server-api | mixFodDeps, package |
| ollama-rocm | goModules, package |
| butterfly | pubcache, package |
| localsend | pubcache, package |
| python313Packages.django | src, package |
| onedriver | goModules, package |
| msieve | src, package |
| outfly | src, cargoDeps, package |
| apx | goModules, package |
| gns3Packages.guiPreview | src, package |
| nwg-bar | goModules, package |
| tests.haskell.cabalSdist.helloFromCabalSdist | src, package |
| gle | src, package |
| wordpressPackages.plugins.simple-login-captcha | src, package |
| prometheus-consul-exporter | src, goModules, package |
| wordpressPackages.plugins.merge-minify-refresh | src, package |
| gephi | fetchedMavenDeps, package |
| ov | goModules, package |
| fnlfmt | src, package |
| wordpressPackages.plugins.hkdev-maintenance-mode | src, package |
| pretix | src, npmDeps, package |
| davix | src, package |
| linuxKernel.packages.linux_xanmod.jool | src, package |
| linuxPackages_xanmod_stable.jool | src, package |
| apgdiff | fetchedMavenDeps, package |
| gns3Packages.serverPreview | src, package |
| kicad-small | src, package |
| megabasterd | fetchedMavenDeps, package |
| wordpressPackages.plugins.wp-import-export-lite | src, package |
| linuxKernel.packages.linux_6_18.jool | src, package |
| perses | goModules, package |
| psysh | composerVendor, package |
| nodePackages.npm-check-updates | src, npmDeps, package |
| wordpressPackages.plugins.wordpress-seo | src, package |
| wordpressPackages.themes.twentynineteen | src, package |
| kicad-unstable | src, package |
| codd | src, package |
| kimai | composerVendor, package |
| liquidsoap | src, package |
| php84Packages.phive | composerVendor, package |
| wordpressPackages.plugins.hcaptcha-for-forms-and-more | src, package |
| mmj2 | fetchedMavenDeps, package |
| python313Packages.miniaudio | src, package |
| linuxPackages_lqx.ecapture | goModules, package |
| python314Packages.django_5_2 | src, package |
| python313Packages.tensorflow-probability | src, package |
| wordpressPackages.themes.twentytwentytwo | src, package |
| linuxPackages_xanmod_stable.ecapture | goModules, package |
| linuxKernel.packages.linux_6_12.ecapture | goModules, package |
| phel | composerVendor, package |
| mopidyPackages.mopidy-spotify | src, package |
| interstellar | pubcache, package |
| firezone-server | mixFodDeps, package |
| pied | pubcache, package |
| lixPackageSets.git.nix-fast-build | src, package |
| python313Packages.ruamel-yaml-clib | src, package |
| wordpressPackages.plugins.static-mail-sender-configurator | src, package |
| shadershark | src, package |
| php83Packages.phpstan | composerVendor, package |
| beam26Packages.ex_doc | mixFodDeps, package |
| wordpressPackages.plugins.wp-fail2ban-addon-contact-form-7 | src, package |
| server-box | pubcache, package |
| phpPackages.psalm | composerVendor, package |
| wordpressPackages.plugins.akismet | src, package |
| mvnd | fetchedMavenDeps, package |
| wordpressPackages.plugins.wp-fail2ban | src, package |
| linuxKernel.packages.linux_xanmod.ecapture | goModules, package |
| spot | src, cargoDeps, package |
| sqlline | fetchedMavenDeps, package |
| cwtch-ui | pubcache, package |
| phpPackages.phive | composerVendor, package |
| netpbm | src, package |
| phpPackages.composer | composerVendor, package |
| python314Packages.pywinbox | src, package |
| domination | src, package |
| ecapture | goModules, package |
| bat-extras.batman | src, package |
| cryptomator-cli | fetchedMavenDeps, package |
| php84Packages.box | composerVendor, package |
| qarte | src, package |
| php84Packages.phpmd | composerVendor, package |
| soundalike | goModules, package |
| firezone-server-domain | mixFodDeps, package |
| saber | pubcache, package |
| matrix-synapse-plugins.matrix-synapse-s3-storage-provider | src, package |
| php83Packages.phing | composerVendor, package |
| python313Packages.alabaster | src, package |
| vdhcoapp | npmDeps, package |
| python313Packages.spacy-lookups-data | src, package |
| oneanime | pubcache, package |
| php82Packages.phpstan | composerVendor, package |
| bat-extras.batdiff | src, package |
| ocaml-pds | src, package |
| nwg-menu | goModules, package |
| k3s | goModules, package |
| linuxPackages_lqx.jool | src, package |
| linuxKernel.packages.linux_hardened.jool | src, package |
| python314Packages.hatch-jupyter-builder | src, package |
| quickgui | pubcache, package |
| linuxKernel.packages.linux_zen.ecapture | goModules, package |
| wordpressPackages.plugins.wp-change-email-sender | src, package |
| i3status-rust | src, cargoDeps, package |
| python314Packages.miniaudio | src, package |
| firezone-server-web | mixFodDeps, package |
| kicad-testing-small | src, package |
| python314Packages.pyparser | src, package |
| anytype-heart | goModules, package |
| appdaemon | src, package |
| simulide_1_0_0 | src, package |
| vinegar | goModules, package |
| wordpressPackages.plugins.gutenberg | src, package |
| gocryptfs | goModules, package |
| python313Packages.vbuild | src, package |
| phpPackages.phpstan | composerVendor, package |
| linuxKernel.packages.linux_6_12_hardened.jool | src, package |
| octavePackages.bim | src, package |
| schemaspy | fetchedMavenDeps, package |
| linuxPackages_xanmod.jool | src, package |
| jol | fetchedMavenDeps, package |
| php84Packages.composer-local-repo-plugin | vendor, package |
| php83Packages.php-cs-fixer | composerVendor, package |
| lemminx | fetchedMavenDeps, package |
| python314Packages.home-assistant-chip-core | src, package |
| sideswap | pubcache, package |
| fishPlugins.spark | src, package |
| wordpressPackages.plugins.opengraph | src, package |
| wox | goModules, package |
| git-ftp | src, package |
| wordpressPackages.plugins.add-widget-after-content | src, package |
| gns3-server | src, package |
| nagiosPlugins.check_mssql_health | src, package |
| simulide_0_4_15 | src, package |
| yabridge | src, package |
| cratedb | fetchedMavenDeps, package |
| grafana | goModules, package |
| php84Packages.phing | composerVendor, package |
| python314Packages.django_5 | src, package |
| chatmcp | pubcache, package |
| robo | composerVendor, package |
| sportstracker | fetchedMavenDeps, package |
| lixPackageSets.lix_2_94.nix-fast-build | src, package |
| wordpressPackages.plugins.surge | src, package |
| nagiosPlugins.check_ups_health | src, package |
| venera | pubcache, package |
| linuxKernel.packages.linux_5_15.jool | src, package |
| linuxKernel.packages.linux_6_12.jool | src, package |
| nwg-drawer | goModules, package |
| gopeed | pubcache, package |
| nezha | goModules, package |
| php83Packages.grumphp | composerVendor, package |
| flarum | composerVendor, package |
| linuxKernel.packages.linux_5_10.ecapture | goModules, package |
| jwm-settings-manager | src, package |
| ex_doc | mixFodDeps, package |
| php82Packages.castor | composerVendor, package |
| php82Packages.phpmd | composerVendor, package |
| joularjx | fetchedMavenDeps, package |
| timezonemap | src, package |
| mathemagix | src, package |
| mariadb-connector-java | fetchedMavenDeps, package |
| simple-live-app | pubcache, package |
| pretty-php | composerVendor, package |
| movim | composerVendor, package |
| musicpod | pubcache, package |
| kubernetes-helmPlugins.helm-dt | src, goModules, package |
| wordpressPackages.plugins.hello-dolly | src, package |
| splix | src, package |
| package-version-server | src, cargoDeps, package |
| bat-extras.batwatch | src, package |
| libreoffice-collabora | src, package |
| php83Packages.composer-local-repo-plugin | vendor, package |
| php84Packages.phpstan | composerVendor, package |
| php84Packages.castor | composerVendor, package |
| k3s_1_35 | goModules, package |
| keybase | goModules, package |
| lixPackageSets.stable.nix-fast-build | src, package |
| python313Packages.pymonctl | src, package |
| wordpressPackages.plugins.wp-user-avatars | src, package |
| commitlint-rs | src, cargoDeps, package |
| wahay | goModules, package |
| python313Packages.home-assistant-chip-core | src, package |
| linuxKernel.packages.linux_lqx.jool | src, package |
| linuxKernel.packages.linux_lqx.ecapture | goModules, package |
