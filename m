From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Packages whose upstream repository is gone
Date: Wed, 28 Oct 2026 05:06:12 +0000
Message-ID: <579930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579930
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

42 packages fetch their source from a repository that is gone: deleted or made private. 

Their source can't be downloaded any more: builds use the copy nixpkgs binary cache already has and potentially will fail to build soon.

Each may need a new source or to be removed.

_If removing a non-leaf package, please pay attention to breaking changes restrictions, please mark as draft for now: #567567_

- [ ] `alcove` 1.7.2: henrikruscon/alcove-releases
- [ ] `ansible-cmdb` 1.31: fboender/ansible-cmdb
- [ ] `batticonplus` 2.0.1: artist4artixlinux/batticonplus
- [ ] `dra-cla` 3.0.5: CoolnsX/dra-cla
- [ ] `emplace` 1.6.0: tversteeg/emplace #580356
- [ ] `git-ps-rs` 7.3.1: uptech/git-ps-rs
- [ ] `hackedbox` 0.8.5.1: museoa/hackedbox
- [ ] `hednsextractor` 1.0.7: HuntDownProject/HEDnsExtractor
- [ ] `kulala-core` 0.37.0: mistweaverco/kulala-core
- [ ] `license-go` 5.0.4: nishanths/license
- [ ] `moxnotify` 0.1.0: mox-desktop/moxnotify
- [ ] `nixmate` 0.7.3: daskladas/nixmate
- [ ] `nixops-dns` 1.0.1: museoa/nixops-dns
- [ ] `phash` 0.9.6: clearscene/pHash
- [ ] `pizarra` 1.7.5: gitlab.com/categulario/pizarra-gtk
- [x] `python313Packages.adsbcot` 9.0.1:  [snstac/adsbcot](https://github.com/snstac/adsbcot) uptream returned
- [ ] `python313Packages.aiscot` 7.1.3: snstac/aiscot
- [ ] `python313Packages.data-grand-lyon-ha` 0.9.0: codeberg.org/Crocmagnon/data_grand_lyon_ha
- [ ] `python313Packages.datasalad` 0.6.0: datalad/datasalad
- [ ] `python313Packages.django-agnocomplete` 2.2.0: peopledoc/django-agnocomplete
- [ ] `python313Packages.iometer` 1.0.2: iometer-gmbh/iometer.py
- [ ] `python313Packages.jsondate` 0.1.3: ilya-kolpakov/jsondate
- [ ] `python313Packages.jsonxs` 0.6: fboender/jsonxs
- [ ] `python313Packages.keyutils` 0.6: sassoftware/python-keyutils
- [ ] `python313Packages.mock-services` 0.3.1: peopledoc/mock-services
- [ ] `python313Packages.paypal-checkout-serversdk` 1.0.1: paypal/Checkout-Python-SDK
- [ ] `python313Packages.polling` 0.3.0: justiniso/polling
- [ ] `python313Packages.proton-client` 0.7.1: ProtonMail/proton-python-client
- [ ] `python313Packages.pycketcasts` 1.0.1: nwithan8/pycketcasts #580361
- [ ] `python313Packages.pyosf` 1.0.5: psychopy/pyosf
- [ ] `python313Packages.python-creole` 1.4.10: jedie/python-creole
- [ ] `python313Packages.readlike` 0.1.3: jangler/readlike
- [ ] `python313Packages.whois` 0.99.3: DannyCork/python-whois
- [ ] `recapp` 1.1.1: amikha1lov/RecApp
- [ ] `spotiflac` 7.2.2: spotbye/SpotiFLAC
- [ ] `steghide` 0.5.1.1: museoa/steghide
- [ ] `tcpkali` 1.1.1: machinezone/tcpkali
- [ ] `terraform-providers.denoland_deno` 0.1.0: denoland/terraform-provider-deno
- [ ] `tree-sitter-grammars.tree-sitter-gemini` 0.1.0: blessanabraham/tree-sitter-gemini
- [ ] `ttylog` 0.31: rocasa/ttylog
- [ ] `vimdoc-language-server` 0.2.2: barrettruth/vimdoc-language-server
- [x] `vimPlugins.inlay-hints-nvim` 0.0.7: MysticalDevil/inlay-hints.nvim #590576
- [ ] `wtwitch` 2.6.3: krathalan/wtwitch #580363

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579930
