From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] figsoda removed as maintainer -- adopt their packages!
Date: Tue, 04 Nov 2025 23:49:06 +0000
Message-ID: <458096.c3488447956@nixpkgs.nixlore.dev>
In-Reply-To: <458096@nixpkgs.nixlore.dev>
References: <458096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458096#issuecomment-3488447956
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages also have maintainers:

- bandwhich = [ "Br1ght0ne" ];
- biome = [ "isabelroses" "wrbbz" ];
- boxxy = [ "dit7ya" ];
- cargo-all-features = [ "matthiasbeyer" ];
- cargo-hakari = [ "macalinao" "nartsisss" ];
- cargo-make = [ "xrelkd" ];
- cargo-release = [ "Gerschtli" ];
- cargo-tarpaulin = [ "HugoReeves" ];
- changie = [ "matthiasbeyer" ];
- comrak = [ "kivikakk" ];
- duf = [ "penguwin" "SigmaSquadron" ];
- dufs = [ "holymonson" ];
- dysk = [ "k0ral" ];
- egglog = [ "XBagon" ];
- emblem = [ "foo-dogsquared" "Aleksanaa" "getchoo" "michaelgrahamevans" ];
- erdtree = [ "zendo" ];
- eva = [ "Ma27" ];
- fclones = [ "cyounkins" ];
- findomain = [ "Br1ght0ne" ];
- fzf-make = [ "Sigmanificient" ];
- gitnr = [ "matthiasbeyer" ];
- hck = [ "gepbird" ];
- hoard = [ "Builditluc" ];
- jaq = [ "siraben" "eljamm" "ethancedwards8" "fricklerhandwerk" "OPNA2608" "Prince213" "wegank" ];
- jless = [ "jfchevrette" ];
- joshuto = [ "totoroot" "xrelkd" ];
- jql = [ "akshgpt7" ];
- jrsonnet = [ "CertainLach" ];
- kalker = [ "lovesegfault" ];
- kmon = [ "matthiasbeyer" ];
- lact = [ "Atemu" "cything" "johnrtitor" ];
- lemmeknow = [ "Br1ght0ne" ];
- lua-language-server = [ "gepbird" "sei40kr" ];
- macchina = [ "414owen" ];
- microbin = [ "dit7ya" ];
- nix-index-unwrapped = [ "bennofs" "ncfavier" ];
- nixpkgs-lint-community = [ "Artturin" ];
- popsicle = [ "13r0ck" ];
- postgres-language-server = [ "myypo" ];
- pw-volume = [ "astro" ];
- pwvucontrol = [ "Guanran928" "johnrtitor" ];
- rq = [ "aristidb" "Br1ght0ne" ];
- rusty-man = [ "Defelo" ];
- rustypaste = [ "seqizz" ];
- sccache = [ "doronbehar" ];
- shaq = [ "mig4ng" ];
- shotgun = [ "lumi-me-not" ];
- simple-http-server = [ "Mephistophiles" ];
- skate = [ "penguwin" ];
- snazy = [ "06kellyjac" ];
- sniffnet = [ "eljamm" "ethancedwards8" "fricklerhandwerk" "OPNA2608" "Prince213" "wegank" ];
- src-cli = [ "keegancsmith" ];
- static-web-server = [ "misilelab" ];
- statix = [ "oppiliappan" ];
- svg2pdf = [ "doronbehar" ];
- sx = [ "thiagokokada" "liberodark" ];
- systeroid = [ "matthiasbeyer" ];
- the-way = [ "numkem" ];
- topiary = [ "nartsisss" ];
- ttop = [ "sikmir" ];
- ttyper = [ "max-niederman" ];

how this list was obtained
I copied the packages listed in this issue, filtered for empty checkboxes, ran `nix repl -f .` in nixpkgs then pasted this:
```nix
:p
let
  pnames = [ "abbreviate" "ain" "anew" "anewer" "anko" "argc" "artem" "askalono" "astronomer" "august" "backdown" "bandwhich" "bartib" "binocle" "biome" "bombardier" "boxxy" "browsr" "cargo-all-features" "cargo-benchcmp" "cargo-binstall" "cargo-bundle" "cargo-codspeed" "cargo-component" "cargo-cranky" "cargo-guppy" "cargo-hakari" "cargo-local-registry" "cargo-make" "cargo-mutants" "cargo-play" "cargo-release" "cargo-shuttle" "cargo-tarpaulin" "cargo-zigbuild" "catnip" "catnip-gtk4" "cauwugo" "cdwe" "cel-go" "changie" "checkpwn" "cherrybomb" "chit" "clima" "codemov" "codevis" "complgen" "comrak" "confetty" "crabz" "critcmp" "csv2svg" "csview" "csvquote" "djot-js" "dnspeep" "doctave" "dogdns" "done" "dool" "duf" "dufs" "dum" "dutree" "dysk" "egglog" "emblem" "emmet-ls" "encpipe" "epick" "erdtree" "erg" "esbuild-config" "eureka-ideas" "eva" "expr" "ezno" "faketty" "fblog" "fclones" "fclones-gui" "fcp" "felix-fm" "fh" "findomain" "fishPlugins.async-prompt" "fishPlugins.autopair" "fontfinder" "frawk" "freshfetch" "frogmouth" "fundoc" "funzzy" "fw" "fzf-make" "gambit-chess" "gdrive3" "genact" "gifski" "git-dive" "git-ignore" "git-mit" "gitnr" "glicol-cli" "glitter" "gobang" "gopatch" "gpython" "gql" "gradescope-submit" "grass-sass" "gridlock" "gtree" "halp" "hayagriva" "hck" "highlight-assertions" "hmm" "hoard" "hors" "httplz" "httpref" "httprobe" "huniq" "hvm" "icebreaker" "image-roll" "inferno" "inlyne" "iwgtk" "jacoco" "jaq" "jen" "jinja2-cli" "jless" "joshuto" "jotdown" "jql" "jrsonnet" "jsonfmt" "jumpy" "kalker" "kbt" "keyscope" "kind2" "kmon" "kool" "lact" "lazycli" "lemmeknow" "lemmy-help" "leptosfmt" "lineselect" "linuxwave" "lipl" "lua-language-server" "luaPackages.vusted" "luaformatter" "lucky-commit" "lunatic" "lurk" "macchina" "markscribe" "mastotool" "mdr" "menyoki" "microbin" "minizign" "mmtc" "mpvScripts.thumbnail" "muffet" "namaka" "nerdfix" "nix-index-unwrapped" "nix-melt" "nixos/modules/config/xdg/mime.nix" "nixos/modules/programs/git.nix" "nixos/modules/programs/sniffnet.nix" "nixos/modules/programs/trippy.nix" "nixpkgs-hammering" "nixpkgs-lint-community" "nomino" "nurl" "oha" "oranda" "org-stats" "orz" "oxlint" "pactorio" "panamax" "patsh" "peep" "perlPackages.EvalSafe" "perlPackages.MsgPackRaw" "perlPackages.NeovimExt" "piknik" "pipe-rename" "piping-server-rust" "pkgtop" "planus" "pods" "poethepoet" "pomsky" "poop" "popsicle" "postgres-language-server" "process-viewer" "projectable" "protox" "proximity-sort" "psitop" "pw-viz" "pw-volume" "pwvucontrol" "pysentation" "python-launcher" "python3Packages.art" "python3Packages.dataclass-factory" "python3Packages.jello" "python3Packages.ochre" "python3Packages.pyfluidsynth" "python3Packages.pynvim" "python3Packages.rich-pixels" "python3Packages.shazamio" "python3Packages.stransi" "python3Packages.textual-universal-directorytree" "python3Packages.universal-pathlib" "python3Packages.xdg-base-dirs" "pzip" "reason-shell" "repgrep" "rewrk" "rhack" "rhai-doc" "riff" "ripdrag" "ripsecrets" "risor" "rlci" "rnr" "roogle" "rq" "rsass" "rsign2" "rslint" "rsonpath" "rtz" "rune" "rune-languageserver" "runiq" "runme" "rust-audit-info" "rust-code-analysis" "rust-petname" "rust-script" "rust-traverse" "rustscan" "rusty-man" "rustycli" "rustypaste" "rustypaste-cli" "rustywind" "safecloset" "sagoin" "samply" "sccache" "scraper" "scriptisto" "shaq" "shell2http" "shotgun" "sic-image-cli" "simple-http-server" "skate" "slingshot" "slippy" "smartcrop" "snazy" "sniffnet" "snixembed" "spacer" "specr-transpile" "src-cli" "star-history" "starcharts" "starlark-rust" "starry" "static-server" "static-web-server" "statix" "strace-analyzer" "suckit" "svg2pdf" "sx" "symbolicator" "synth" "systeroid" "teehee" "teip" "tela-icon-theme" "termimage" "textplots" "texture-synthesis" "the-way" "theme-sh" "thokr" "tidy-viewer" "timelimit" "tml" "toml2nix" "topiary" "trippy" "ttop" "ttyper" "turtle-build" "tv" "typer" "typeshare" "typical" "typst-live" "typstfmt " "tyson" "unfurl" "unimap" "unzrip" "upiano" "verco" "vimPlugins.nvim-treesitter" "wasmer-pack" "wthrr" "xq-xml" "yaegi" "zet" "zps" "ztags" "zxpy" ];
  getMaintainers = pkg: map (maintainer: maintainer.github) (pkg.meta.maintainers or []);
  allPackages = map (pname: { name = pname; value = getMaintainers pkgs.${pname} or {}; }) pnames;
  packagesWithMaintainers = lib.filter (pkg: pkg.value != []) allPackages;
in
  lib.listToAttrs packagesWithMaintainers
```
