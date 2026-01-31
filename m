From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Sat, 31 Jan 2026 21:51:09 +0000
Message-ID: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are ~200 that don't have pname and/or version exposed; this means services like https://repology.org and https://search.nixos.org can't correctly display version and pname.

To fix this we should set pname and version on all packages that are missing it.

## Checklist

No `pname`
- [ ] beam27Packages.hex
- [ ] beam28Packages.hex
- [ ] beam29Packages.hex
- [ ] beamMinimal27Packages.hex
- [ ] beamMinimal28Packages.hex
- [ ] beamMinimal29Packages.hex
- [ ] cow #592050
- [x] quake-shareware #592054

No `pname` and no `version`
- [ ] alsa-plugins-wrapper
- [ ] arfWrapper
- [ ] budgie-gsettings-overrides
- [ ] cargo-auditable-cargo-wrapper
- [ ] cinnamon-gsettings-overrides
- [ ] common-updater-scripts
- [ ] ctagsWrapped
- [ ] darwin.linux-builder
- [ ] darwin.linux-builder-vz
- [ ] darwin.linux-builder-x86_64
- [ ] darwin.signingUtils
- [ ] darwin.xcode-macros
- [ ] deterministic-host-uname
- [ ] deterministic-uname
- [ ] devmode
- [ ] dhallPackages.Prelude
- [ ] dhallPackages.dhall-cloudformation
- [ ] dhallPackages.dhall-grafana
- [ ] dhallPackages.dhall-kubernetes
- [ ] dictdDBs.deu2eng
- [ ] dictdDBs.eng2deu
- [ ] dictdDBs.eng2fra
- [ ] dictdDBs.eng2jpn
- [ ] dictdDBs.eng2nld
- [ ] dictdDBs.eng2rus
- [ ] dictdDBs.epo2eng
- [ ] dictdDBs.fra2eng
- [ ] dictdDBs.jpn2eng
- [ ] dictdDBs.mueller_eng2rus_pkg
- [ ] dictdDBs.nld2eng
- [ ] distccMasquerade
- [ ] dotcolon-fonts
- [ ] dotnetCorePackages.generate-dotnet-sdk
- [ ] dotnetCorePackages.patchNupkgs
- [ ] dotnetbuildhelpers
- [ ] drawio-headless #491679
- [ ] dri-pkgconfig-stub
- [ ] edido
- [ ] empty-pdf
- [ ] emptyDirectory
- [ ] emptyFile
- [ ] evolutionWithPlugins
- [ ] expand-response-params
- [ ] fakeNss
- [ ] freebsd.boot-install
- [ ] freebsd.freebsd_wordexp
- [ ] freebsd.locales
- [ ] freebsd.ports
- [ ] freebsd.source
- [ ] freebsd.xargs-j
- [ ] gawk-with-extensions
- [ ] gclient2nix
- [ ] geany-with-vte
- [ ] glibc_multi
- [ ] gnome.nixos-gsettings-overrides
- [ ] grub2_pvgrub_image
- [ ] grub2_pvhgrub_image
- [ ] haskell.package-list
- [ ] haxePackages.hxnodejs_6
- [ ] hello-go
- [ ] hunspellDicts.all
- [ ] hyphenDicts.all
- [ ] ibus-engines.typing-booster
- [ ] ibus-with-plugins
- [ ] ihaskell
- [ ] indi-full
- [ ] indi-full-nonfree
- [ ] indi-with-drivers
- [ ] influxdb2
- [ ] inkscape-extensions.inkcut
- [ ] jre-generate-cacerts
- [ ] jsonSchemaCatalogs.tests.test-with-json-schema-catalog-rs
- [ ] kakoune
- [ ] kdePackages.fcitx5-with-addons
- [ ] keen4
- [ ] keycloakPlugins.junixsocket-common
- [ ] keycloakPlugins.junixsocket-mysql
- [ ] keycloakPlugins.junixsocket-native-common
- [ ] keycloakPlugins.quarkus-systemd-notify
- [ ] keycloakPlugins.quarkus-systemd-notify-deployment
- [ ] klipper-flash
- [ ] klipper-genconf
- [ ] kubernetes-helm-wrapped
- [ ] kubeval-schema
- [ ] league-of-moveable-type
- [ ] libiconv
- [ ] libxml2Python
- [ ] linuxKernel.packages.linux_6_1.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_6_12.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_6_18.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_6_6.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_7_3.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_xanmod.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_xanmod_latest.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_xanmod_stable.ebpf-headers #592057
- [ ] linuxKernel.packages.linux_zen.ebpf-headers #592057
- [ ] linuxPackages.ebpf-headers #592057
- [ ] linuxPackages_latest.ebpf-headers #592057
- [ ] linuxPackages_xanmod.ebpf-headers #592057
- [ ] linuxPackages_xanmod_latest.ebpf-headers #592057
- [ ] linuxPackages_xanmod_stable.ebpf-headers #592057
- [ ] linuxPackages_zen.ebpf-headers #592057
- [ ] llm
- [ ] make-minimal-bootstrap-sources
- [ ] makeDBusConf
- [ ] mate-gsettings-overrides
- [ ] nafees
- [ ] nemo-with-extensions
- [ ] netbsd.headers
- [ ] netbsd.source
- [ ] netflix
- [ ] nix-generate-from-cpan
- [ ] nix-info
- [ ] nix-info-tested
- [ ] nix-prefetch-docker
- [ ] nix-prefetch-scripts
- [ ] nixops_unstable_full
- [ ] nixops_unstable_minimal
- [ ] nixos-build-vms
- [ ] nixos-container
- [ ] nixos-enter
- [ ] nixos-grub2-theme
- [ ] nixos-install
- [ ] nuget-to-json
- [ ] nukeReferences
- [ ] nvidia-docker
- [ ] nvidiaCtkPackages.nvidia-docker
- [ ] ocf-resource-agents
- [ ] octave-kernel.launcher
- [ ] oilrush
- [ ] openbsd.compat
- [ ] openbsd.source
- [ ] packr
- [ ] pantheon.elementary-gsettings-schemas
- [ ] powerline-symbols
- [ ] prefetch-swiftpm-deps
- [ ] primus
- [ ] qt6Packages.fcitx5-with-addons
- [ ] rWrapper
- [ ] radianWrapper
- [ ] removeReferencesTo
- [ ] replace-secret
- [ ] rfkill_udev
- [ ] rocmPackages.rocm-tests
- [ ] sm64baserom
- [ ] swh
- [ ] swiftPackages.prefetch-swiftpm-deps
- [ ] swiftPackages.swiftpm2nix
- [ ] swiftpm2nix
- [ ] tempora_lgc
- [ ] testSignedPackages.uefiCertificate
- [ ] ttnn-visualizer
- [ ] tusc-sh
- [ ] update-python-libraries
- [ ] usb-blaster-udev-rules
- [ ] ut2004Packages.data
- [ ] ut2004Packages.image
- [ ] vscode-extension-update
- [ ] wolfram-notebook
- [ ] writeDarwinBundle
- [ ] xdummy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485742
