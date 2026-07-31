From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-07-31
Date: Fri, 31 Jul 2026 20:41:53 +0000
Message-ID: <547892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547892
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates typstPackages to match Typst Universe as of 2026-07-31, at commit 1bd8f481a2325d244f27a223bc48ee7213b44223.

It was regenerated with maintainers/scripts/update-typst-packages.py.

- Typst Packages data source: typst/packages@1bd8f48
- Nixpkgs upstream reference: NixOS/nixpkgs@a5edba4

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  :white_check_mark: 333 packages built:

- typstPackages.accelerated-jacow
- typstPackages.accelerated-jacow_0_14_1
- typstPackages.aero-dhbw
- typstPackages.aero-dhbw_0_2_0
- typstPackages.aero-dhbw_0_2_1
- typstPackages.aero-dhbw_0_3_0
- typstPackages.aero-dhbw_0_4_0
- typstPackages.aio-studi-and-thesis
- typstPackages.aio-studi-and-thesis_0_1_4
- typstPackages.altacv
- typstPackages.altacv_1_5_0
- typstPackages.ansi-render
- typstPackages.ansi-render_0_9_1
- typstPackages.ascii-ipa
- typstPackages.ascii-ipa_2_1_0
- typstPackages.baler
- typstPackages.bar-point
- typstPackages.basic-cv-with-photo
- typstPackages.basic-cv-with-photo_0_2_10
- typstPackages.beago-suite
- typstPackages.beago-suite_0_1_0
- typstPackages.beautiframe
- typstPackages.beautiframe_0_3_0
- typstPackages.beautitled
- typstPackages.beautitled_0_2_7
- typstPackages.bhs-school-bundle
- typstPackages.bhs-school-bundle_0_3_0
- typstPackages.bhs-school-bundle_0_3_1
- typstPackages.black-angular-frame
- typstPackages.black-angular-frame_0_1_0
- typstPackages.bookly
- typstPackages.bookly_4_0_1
- typstPackages.bookly_4_1_0
- typstPackages.bookly_4_1_1
- typstPackages.bookly_4_1_2
- typstPackages.breather
- typstPackages.breezy-report
- typstPackages.brilliant-cv
- typstPackages.brilliant-cv_4_0_1
- typstPackages.callisto
- typstPackages.callisto_0_2_5
- typstPackages.chordx
- typstPackages.chordx_0_7_0
- typstPackages.circuiteria
- typstPackages.circuiteria_0_2_0
- typstPackages.citegeist
- typstPackages.citegeist_0_2_2
- typstPackages.citegeist_0_3_0
- typstPackages.classic-msc-thesis
- typstPackages.classic-ppgsi
- typstPackages.clean-math-paper
- typstPackages.clean-math-paper_0_2_7
- typstPackages.clean-othaw
- typstPackages.clean-othaw_0_3_5
- typstPackages.cmarker
- typstPackages.cmarker_0_1_9
- typstPackages.codepoint
- typstPackages.codepoint_0_2_1
- typstPackages.community-cnam-thesis
- typstPackages.computer-framer
- typstPackages.conic-toan
- typstPackages.conic-toan_0_3_0
- typstPackages.coral-cv
- typstPackages.crisp-cv
- typstPackages.ctz-euclide
- typstPackages.ctz-euclide_0_1_5
- typstPackages.curriculo-acad
- typstPackages.curriculo-acad_0_1_1
- typstPackages.datify
- typstPackages.datify-core
- typstPackages.datify-core_1_0_0
- typstPackages.datify_1_0_1
- typstPackages.definitely-not-isec-slides
- typstPackages.definitely-not-isec-slides_1_0_1
- typstPackages.dhbw-oderso
- typstPackages.dhbw-oderso_2_2_0
- typstPackages.diffst
- typstPackages.diprint
- typstPackages.dragonling
- typstPackages.dragonling_0_3_0
- typstPackages.econ-working-paper
- typstPackages.econ-working-paper_0_5_1
- typstPackages.efilrst
- typstPackages.efilrst_0_3_2
- typstPackages.eggs
- typstPackages.eggs_0_8_0
- typstPackages.ensl-internship
- typstPackages.ethz-cadmo-inspired-thesis
- typstPackages.examy
- typstPackages.exemel
- typstPackages.exercise-bank
- typstPackages.exercise-bank_0_5_1
- typstPackages.exercise-bank_0_5_2
- typstPackages.exercise-bank_0_6_0
- typstPackages.faithful-acmart
- typstPackages.fitchcraft
- typstPackages.fitchcraft_1_0_0
- typstPackages.fun-article
- typstPackages.fun-article_0_1_0
- typstPackages.functable
- typstPackages.gairm-import
- typstPackages.gairm-import_0_8_1
- typstPackages.gbt9704-gongwen
- typstPackages.gbt9704-gongwen_0_1_0
- typstPackages.gribouille
- typstPackages.gribouille_0_4_1
- typstPackages.gribouille_0_5_0
- typstPackages.grid-cv
- typstPackages.hadronic-rirekisho
- typstPackages.haita
- typstPackages.haita_0_2_1
- typstPackages.hanqing
- typstPackages.hanqing_0_1_0
- typstPackages.haw-hamburg
- typstPackages.haw-hamburg-bachelor-thesis
- typstPackages.haw-hamburg-bachelor-thesis_0_8_2
- typstPackages.haw-hamburg-expose
- typstPackages.haw-hamburg-master-thesis
- typstPackages.haw-hamburg-master-thesis_0_8_2
- typstPackages.haw-hamburg-report
- typstPackages.haw-hamburg-report_0_8_2
- typstPackages.haw-hamburg_0_8_2
- typstPackages.heading-resume
- typstPackages.invoice-pro
- typstPackages.invoice-pro_0_3_2
- typstPackages.iridis
- typstPackages.iridis_0_1_0
- typstPackages.jurlstify
- typstPackages.jurlstify_0_2_1
- typstPackages.juti
- typstPackages.juti_0_1_0
- typstPackages.kalt
- typstPackages.keyle
- typstPackages.keyle_0_3_0
- typstPackages.larrow
- typstPackages.larrow_1_1_0
- typstPackages.lasaveur
- typstPackages.lasaveur_0_1_4
- typstPackages.magic-cubes
- typstPackages.malos-presets
- typstPackages.malos-presets_1_3_0
- typstPackages.maquette
- typstPackages.maquette_0_1_1
- typstPackages.mastermind
- typstPackages.materia
- typstPackages.mcx
- typstPackages.mcx_0_3_0
- typstPackages.mcx_0_4_0
- typstPackages.mesa
- typstPackages.minerva-thesis
- typstPackages.minerva-thesis_0_2_2
- typstPackages.minerva-thesis_0_2_3
- typstPackages.mkuipers-ulusofona
- typstPackages.modern-buaa-thesis
- typstPackages.modern-buaa-thesis_0_3_0
- typstPackages.modern-class-presentation
- typstPackages.modern-hsh-thesis
- typstPackages.modern-hsh-thesis_1_1_1
- typstPackages.modern-innopolis-thesis
- typstPackages.modern-innopolis-thesis_0_1_1
- typstPackages.modern-project-report
- typstPackages.modernpro-coverletter
- typstPackages.modernpro-coverletter_0_0_8
- typstPackages.modernpro-cv
- typstPackages.modernpro-cv_1_3_0
- typstPackages.molchemist
- typstPackages.molchemist_0_1_2
- typstPackages.molfig
- typstPackages.molfig_0_1_1
- typstPackages.molfig_0_1_2
- typstPackages.na-arabox
- typstPackages.nexus-tools
- typstPackages.nexus-tools_0_1_0
- typstPackages.noteworks
- typstPackages.ntust-thesis-unofficial
- typstPackages.ntust-thesis-unofficial_1_1_0
- typstPackages.numera
- typstPackages.obelisk
- typstPackages.obelisk_0_1_0
- typstPackages.ornacover
- typstPackages.ost-ifs-thesis
- typstPackages.owl-lst-thesis
- typstPackages.parcio-slides
- typstPackages.parcio-slides_0_1_2
- typstPackages.parcio-thesis
- typstPackages.parcio-thesis_0_3_0
- typstPackages.pasquino
- typstPackages.patstdlib
- typstPackages.patstdlib_0_3_1
- typstPackages.phonokit
- typstPackages.phonokit_0_5_11
- typstPackages.piclabeler
- typstPackages.pivot
- typstPackages.pivot_0_1_0
- typstPackages.pivot_0_2_0
- typstPackages.pku-thesis-pass
- typstPackages.presio
- typstPackages.presio_0_2_1
- typstPackages.prinzipien
- typstPackages.prometeu-thesis
- typstPackages.prometeu-thesis_1_0_0
- typstPackages.proteograph
- typstPackages.proteograph_0_2_3
- typstPackages.proxim
- typstPackages.proxim_0_1_0
- typstPackages.quati-abnt
- typstPackages.quati-abnt_0_0_4
- typstPackages.quick-vertex
- typstPackages.quick-vertex_0_1_0
- typstPackages.quill
- typstPackages.quill_0_7_3
- typstPackages.quizforge
- typstPackages.ratsch-bmim
- typstPackages.ratsch-bmim_0_3_0
- typstPackages.ratsch-bmim_0_4_0
- typstPackages.reprobe
- typstPackages.riichinator
- typstPackages.riichinator_0_1_0
- typstPackages.sang-math
- typstPackages.sang-math_1_0_0
- typstPackages.sang-math_1_0_1
- typstPackages.sang-math_1_0_2
- typstPackages.sang-math_1_0_3
- typstPackages.scenery
- typstPackages.sertyp
- typstPackages.sertyp_0_1_4
- typstPackages.shiroa
- typstPackages.shiroa-mdbook
- typstPackages.shiroa-mdbook_0_3_1
- typstPackages.shiroa-starlight
- typstPackages.shiroa-starlight_0_3_1
- typstPackages.shiroa_0_3_1
- typstPackages.shuimu-touying
- typstPackages.shuimu-touying_0_4_0
- typstPackages.signal-resume
- typstPackages.silky-letter-insa
- typstPackages.silky-letter-insa_0_2_2
- typstPackages.silky-report-insa
- typstPackages.silky-report-insa_0_5_2
- typstPackages.silky-slides-insa
- typstPackages.silky-slides-insa_0_1_1
- typstPackages.simple-nwu-year-paper
- typstPackages.simple-plot
- typstPackages.simple-plot_0_9_0
- typstPackages.simple-plot_0_9_1
- typstPackages.spicky
- typstPackages.ssrn-scribe
- typstPackages.ssrn-scribe_0_9_1
- typstPackages.stair-division
- typstPackages.staunton
- typstPackages.staunton_0_1_0
- typstPackages.staunton_0_2_1
- typstPackages.staunton_0_2_2
- typstPackages.staunton_0_3_0
- typstPackages.strict-modern-uestc-thesis
- typstPackages.supercharged-hm
- typstPackages.supercharged-hm_1_0_0
- typstPackages.taskize
- typstPackages.taskize_0_2_5
- typstPackages.taskize_0_2_6
- typstPackages.taskize_0_2_7
- typstPackages.tcdm
- typstPackages.tcdm_0_0_2
- typstPackages.tdtr
- typstPackages.tdtr_0_5_5
- typstPackages.tdtr_0_6_0
- typstPackages.tfgei
- typstPackages.tfgei_0_1_2
- typstPackages.tfgei_0_2_0
- typstPackages.theoframe
- typstPackages.theoretic
- typstPackages.theoretic_0_3_1
- typstPackages.thwildau-telematics
- typstPackages.thwildau-telematics_0_1_0
- typstPackages.tiefcars
- typstPackages.tiefcars_0_2_0
- typstPackages.tieffiction
- typstPackages.tieffiction_0_2_0
- typstPackages.tiefletter
- typstPackages.tiefletter_0_2_1
- typstPackages.tieflied
- typstPackages.tieflied_0_2_1
- typstPackages.timble
- typstPackages.timble_1_1_0
- typstPackages.touying-liu-nyckel
- typstPackages.tschich
- typstPackages.tschich_0_1_0
- typstPackages.tybloch
- typstPackages.typart
- typstPackages.typart_0_1_0
- typstPackages.typed-dsa
- typstPackages.typed-dsa_0_1_0
- typstPackages.typed-dsa_0_2_0
- typstPackages.typed-dsa_0_3_0
- typstPackages.typed-dsa_0_3_1
- typstPackages.typed-dsa_0_4_0
- typstPackages.typed-dsa_0_5_0
- typstPackages.typed-scores
- typstPackages.typed-scores_0_1_0
- typstPackages.typed-smiles
- typstPackages.typed-smiles_0_4_2
- typstPackages.typed-smiles_0_5_0
- typstPackages.typed-smiles_0_6_0
- typstPackages.typed-smiles_0_6_1
- typstPackages.typed-smiles_0_7_0
- typstPackages.typed-smiles_0_8_0
- typstPackages.typed-smiles_0_9_0
- typstPackages.typed-smiles_0_9_1
- typstPackages.typshade
- typstPackages.typshade_0_1_3
- typstPackages.typsy
- typstPackages.typsy_0_2_2
- typstPackages.typsy_0_2_3
- typstPackages.unofficial-jascome-34j
- typstPackages.unofficial-pku-mpl
- typstPackages.unofficial-whu-lab-report
- typstPackages.unofficial-whu-lab-report_0_1_0
- typstPackages.vhdl-parse
- typstPackages.visillos-excelencia
- typstPackages.visillos-excelencia_0_1_0
- typstPackages.vlna
- typstPackages.vlna_0_1_1
- typstPackages.vlna_0_2_0
- typstPackages.wired-ieee
- typstPackages.xmlit
- typstPackages.xwysyy
- typstPackages.xwysyy_0_1_0
- typstPackages.xwysyy_0_3_0
- typstPackages.yuuko-report
- typstPackages.zap
- typstPackages.zap_0_5_0
- typstPackages.zen-zine
- typstPackages.zen-zine_0_4_0

## Package updates

:white_check_mark: 105 packages updated
| Package | Change |
| --- | --- |
| `accelerated-jacow` | `0.14.1` → `0.15.0` |
| `aero-dhbw` | `0.2.0` → `0.4.1` |
| `aio-studi-and-thesis` | `0.1.4` → `0.2.0` |
| `altacv` | `1.5.0` → `1.6.0` |
| `ansi-render` | `0.9.1` → `0.9.2` |
| `ascii-ipa` | `2.1.0` → `2.2.0` |
| `beautiframe` | `0.3.0` → `0.4.0` |
| `beautitled` | `0.2.7` → `0.3.0` |
| `bhs-school-bundle` | `0.3.0` → `0.3.2` |
| `black-angular-frame` | `0.1.0` → `0.1.1` |
| `bookly` | `4.0.1` → `4.1.3` |
| `brilliant-cv` | `4.0.1` → `4.1.0` |
| `callisto` | `0.2.5` → `0.3.0` |
| `chordx` | `0.7.0` → `0.8.0` |
| `circuiteria` | `0.2.0` → `0.2.1` |
| `citegeist` | `0.2.2` → `0.3.1` |
| `clean-math-paper` | `0.2.7` → `0.2.8` |
| `clean-othaw` | `0.3.5` → `0.3.6` |
| `cmarker` | `0.1.9` → `0.1.10` |
| `codepoint` | `0.2.1` → `0.2.2` |
| `ctz-euclide` | `0.1.5` → `0.2.0` |
| `curriculo-acad` | `0.1.1` → `0.1.2` |
| `datify` | `1.0.1` → `1.3.0` |
| `datify-core` | `1.0.0` → `2.1.0` |
| `definitely-not-isec-slides` | `1.0.1` → `1.1.0` |
| `dragonling` | `0.3.0` → `0.3.1` |
| `econ-working-paper` | `0.5.1` → `0.6.0` |
| `efilrst` | `0.3.2` → `0.3.3` |
| `eggs` | `0.8.0` → `0.9.0` |
| `exercise-bank` | `0.5.1` → `0.6.1` |
| `fitchcraft` | `1.0.0` → `1.0.1` |
| `fun-article` | `0.1.0` → `0.2.0` |
| `gairm-import` | `0.8.1` → `0.9.0` |
| `gribouille` | `0.4.1` → `0.6.0` |
| `hanqing` | `0.1.0` → `0.1.1` |
| `haw-hamburg` | `0.8.2` → `0.9.0` |
| `haw-hamburg-bachelor-thesis` | `0.8.2` → `0.9.0` |
| `haw-hamburg-master-thesis` | `0.8.2` → `0.9.0` |
| `haw-hamburg-report` | `0.8.2` → `0.9.0` |
| `invoice-pro` | `0.3.2` → `0.4.0` |
| `iridis` | `0.1.0` → `0.2.0` |
| `jurlstify` | `0.2.1` → `0.3.0` |
| `juti` | `0.1.0` → `0.1.1` |
| `keyle` | `0.3.0` → `0.4.0` |
| `larrow` | `1.1.0` → `1.2.0` |
| `lasaveur` | `0.1.4` → `0.1.5` |
| `malos-presets` | `1.3.0` → `1.4.0` |
| `maquette` | `0.1.1` → `0.1.2` |
| `mcx` | `0.3.0` → `0.4.1` |
| `minerva-thesis` | `0.2.2` → `0.2.4` |
| `modern-buaa-thesis` | `0.3.0` → `0.4.0` |
| `modern-hsh-thesis` | `1.1.1` → `1.1.2` |
| `modern-innopolis-thesis` | `0.1.1` → `0.1.2` |
| `modernpro-coverletter` | `0.0.8` → `1.0.0` |
| `modernpro-cv` | `1.3.0` → `2.0.0` |
| `molchemist` | `0.1.2` → `0.1.3` |
| `molfig` | `0.1.1` → `0.1.3` |
| `nexus-tools` | `0.1.0` → `0.2.0` |
| `ntust-thesis-unofficial` | `1.1.0` → `1.2.0` |
| `obelisk` | `0.1.0` → `0.2.0` |
| `parcio-slides` | `0.1.2` → `0.2.0` |
| `parcio-thesis` | `0.3.0` → `0.3.1` |
| `patstdlib` | `0.3.1` → `0.3.2` |
| `phonokit` | `0.5.11` → `0.5.12` |
| `pivot` | `0.1.0` → `0.3.0` |
| `presio` | `0.2.1` → `0.2.2` |
| `prometeu-thesis` | `1.0.0` → `1.1.0` |
| `proteograph` | `0.2.3` → `0.2.4` |
| `proxim` | `0.1.0` → `0.2.0` |
| `quati-abnt` | `0.0.4` → `0.1.0` |
| `quill` | `0.7.3` → `0.8.0` |
| `ratsch-bmim` | `0.3.0` → `0.4.1` |
| `riichinator` | `0.1.0` → `0.1.1` |
| `sertyp` | `0.1.4` → `0.1.5` |
| `shiroa` | `0.3.1` → `0.4.0` |
| `shiroa-mdbook` | `0.3.1` → `0.4.0` |
| `shiroa-starlight` | `0.3.1` → `0.4.0` |
| `shuimu-touying` | `0.4.0` → `0.4.1` |
| `silky-letter-insa` | `0.2.2` → `0.2.3` |
| `silky-report-insa` | `0.5.2` → `0.5.3` |
| `silky-slides-insa` | `0.1.1` → `0.2.0` |
| `simple-plot` | `0.9.0` → `1.0.0` |
| `ssrn-scribe` | `0.9.1` → `0.10.0` |
| `supercharged-hm` | `1.0.0` → `1.1.0` |
| `taskize` | `0.2.5` → `0.2.8` |
| `tcdm` | `0.0.2` → `0.0.3` |
| `tdtr` | `0.5.5` → `0.6.1` |
| `tfgei` | `0.1.2` → `0.2.1` |
| `theoretic` | `0.3.1` → `0.4.0` |
| `thwildau-telematics` | `0.1.0` → `0.1.1` |
| `tiefcars` | `0.2.0` → `0.2.1` |
| `tieffiction` | `0.2.0` → `0.2.1` |
| `tiefletter` | `0.2.1` → `0.2.2` |
| `tieflied` | `0.2.1` → `0.2.2` |
| `timble` | `1.1.0` → `1.2.0` |
| `typart` | `0.1.0` → `0.1.1` |
| `typed-smiles` | `0.4.2` → `0.10.0` |
| `typshade` | `0.1.3` → `0.1.4` |
| `typsy` | `0.2.2` → `0.2.4` |
| `unofficial-whu-lab-report` | `0.1.0` → `0.1.1` |
| `visillos-excelencia` | `0.1.0` → `0.2.0` |
| `vlna` | `0.1.1` → `0.3.0` |
| `xwysyy` | `0.1.0` → `0.4.0` |
| `zap` | `0.5.0` → `0.6.0` |
| `zen-zine` | `0.4.0` → `0.5.0` |

:new: 69 packages added
| Package | Version |
| --- | --- |
| `baler` | `0.1.0` |
| `bar-point` | `0.1.0` |
| `basic-cv-with-photo` | `0.2.11` |
| `beago-suite` | `0.2.0` |
| `breather` | `0.1.0` |
| `breezy-report` | `0.1.0` |
| `classic-msc-thesis` | `0.1.0` |
| `classic-ppgsi` | `0.1.0` |
| `community-cnam-thesis` | `0.1.0` |
| `computer-framer` | `1.0.0` |
| `conic-toan` | `0.3.1` |
| `coral-cv` | `0.1.0` |
| `crisp-cv` | `1.0.0` |
| `dhbw-oderso` | `2.3.0` |
| `diffst` | `0.1.0` |
| `diprint` | `0.1.1` |
| `ensl-internship` | `0.1.0` |
| `ethz-cadmo-inspired-thesis` | `0.1.0` |
| `examy` | `0.2.0` |
| `exemel` | `0.1.0` |
| `faithful-acmart` | `0.1.0` |
| `functable` | `0.1.0` |
| `gbt9704-gongwen` | `0.2.0` |
| `grid-cv` | `0.1.0` |
| `hadronic-rirekisho` | `0.1.0` |
| `haita` | `0.3.0` |
| `haw-hamburg-expose` | `0.9.0` |
| `heading-resume` | `0.1.0` |
| `kalt` | `0.1.0` |
| `magic-cubes` | `0.1.0` |
| `mastermind` | `0.1.0` |
| `materia` | `0.1.0` |
| `mesa` | `0.1.0` |
| `mkuipers-ulusofona` | `0.1.0` |
| `modern-class-presentation` | `0.1.0` |
| `modern-project-report` | `0.1.0` |
| `na-arabox` | `0.1.0` |
| `noteworks` | `0.2.0` |
| `numera` | `0.0.1` |
| `ornacover` | `0.1.0` |
| `ost-ifs-thesis` | `1.0.0` |
| `owl-lst-thesis` | `0.1.0` |
| `pasquino` | `0.1.0` |
| `piclabeler` | `0.1.0` |
| `pku-thesis-pass` | `0.1.0` |
| `prinzipien` | `0.1.3` |
| `quick-vertex` | `0.1.1` |
| `quizforge` | `0.1.0` |
| `reprobe` | `0.1.0` |
| `sang-math` | `1.0.4` |
| `scenery` | `0.1.0` |
| `signal-resume` | `0.1.0` |
| `simple-nwu-year-paper` | `0.1.0` |
| `spicky` | `0.1.0` |
| `stair-division` | `0.1.0` |
| `staunton` | `1.0.0` |
| `strict-modern-uestc-thesis` | `2.0.0` |
| `theoframe` | `0.1.0` |
| `touying-liu-nyckel` | `0.1.0` |
| `tschich` | `0.2.0` |
| `tybloch` | `0.1.0` |
| `typed-dsa` | `0.5.1` |
| `typed-scores` | `0.2.0` |
| `unofficial-jascome-34j` | `1.0.4` |
| `unofficial-pku-mpl` | `0.1.0` |
| `vhdl-parse` | `0.1.0` |
| `wired-ieee` | `1.0.0` |
| `xmlit` | `0.1.3` |
| `yuuko-report` | `0.1.0` |

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547892
base-commit: 9d287eb576386d7c5c90dd753237191b42fe69c7
