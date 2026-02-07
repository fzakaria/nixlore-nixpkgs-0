From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: migrate toPythonApplication to by-name
Date: Sat, 07 Feb 2026 01:03:33 +0000
Message-ID: <487808.patch.66d5d204c483@nixpkgs.nixlore.dev>
In-Reply-To: <487808@nixpkgs.nixlore.dev>
References: <487808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487808/commits/66d5d204c483eaccac274f6fb2f7ab3747248428
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acquire/package.nix           |   2 +
 pkgs/by-name/ac/actdiag/package.nix           |   2 +
 pkgs/by-name/ai/aioblescan/package.nix        |   2 +
 pkgs/by-name/an/ansi2html/package.nix         |   2 +
 pkgs/by-name/an/ansible-builder/package.nix   |   2 +
 pkgs/by-name/an/anybadge/package.nix          |   2 +
 pkgs/by-name/ao/aocd/package.nix              |   2 +
 pkgs/by-name/ap/apprise/package.nix           |   2 +
 pkgs/by-name/ar/arelle/package.nix            |   2 +
 pkgs/by-name/ar/argparse-manpage/package.nix  |   2 +
 pkgs/by-name/au/auditwheel/package.nix        |   2 +
 pkgs/by-name/au/autoflake/package.nix         |   2 +
 pkgs/by-name/aw/aws-adfs/package.nix          |   2 +
 pkgs/by-name/ba/bandit/package.nix            |   2 +
 pkgs/by-name/ba/basedmypy/package.nix         |   2 +
 pkgs/by-name/be/beancount-black/package.nix   |   2 +
 pkgs/by-name/be/beancount/package.nix         |   2 +
 pkgs/by-name/be/beancount_2/package.nix       |   2 +
 pkgs/by-name/be/beanhub-cli/package.nix       |   2 +
 pkgs/by-name/be/beanquery/package.nix         |   2 +
 pkgs/by-name/be/beautysh/package.nix          |   2 +
 pkgs/by-name/be/behave/package.nix            |   2 +
 pkgs/by-name/bi/biliass/package.nix           |   2 +
 pkgs/by-name/bl/black-macchiato/package.nix   |   2 +
 pkgs/by-name/bl/black/package.nix             |   2 +
 pkgs/by-name/bl/blacken-docs/package.nix      |   2 +
 pkgs/by-name/bl/blockdiag/package.nix         |   2 +
 pkgs/by-name/bl/blocksat-cli/package.nix      |   2 +
 pkgs/by-name/bl/bloodhound-py/package.nix     |   2 +
 pkgs/by-name/br/breezy/package.nix            |   2 +
 pkgs/by-name/bu/buildcatrust/package.nix      |   2 +
 pkgs/by-name/bu/bump2version/package.nix      |   2 +
 pkgs/by-name/bu/bundlewrap/package.nix        |   2 +
 pkgs/by-name/cd/cdxj-indexer/package.nix      |   2 +
 pkgs/by-name/ce/certipy/package.nix           |   2 +
 pkgs/by-name/cl/cleanit/package.nix           |   2 +
 pkgs/by-name/cl/clevercsv/package.nix         |   2 +
 pkgs/by-name/cl/clickgen/package.nix          |   2 +
 pkgs/by-name/cl/clickhouse-cli/package.nix    |   2 +
 pkgs/by-name/co/coloredlogs/package.nix       |   2 +
 pkgs/by-name/co/cookiecutter/package.nix      |   2 +
 pkgs/by-name/co/corsair/package.nix           |   2 +
 pkgs/by-name/co/cot/package.nix               |   2 +
 pkgs/by-name/cr/credstash/package.nix         |   2 +
 pkgs/by-name/cr/crossplane/package.nix        |   2 +
 .../by-name/cs/css-html-js-minify/package.nix |   2 +
 pkgs/by-name/cs/csv2md/package.nix            |   2 +
 pkgs/by-name/cv/cve/package.nix               |   2 +
 pkgs/by-name/da/dataclass-wizard/package.nix  |   2 +
 pkgs/by-name/da/datalad-gooey/package.nix     |   2 +
 pkgs/by-name/da/datalad/package.nix           |   2 +
 pkgs/by-name/da/datasette/package.nix         |   2 +
 pkgs/by-name/db/dbt/package.nix               |   2 +
 pkgs/by-name/de/deep-translator/package.nix   |   2 +
 pkgs/by-name/de/deepdiff/package.nix          |   2 +
 pkgs/by-name/de/dehinter/package.nix          |   2 +
 pkgs/by-name/de/detect-secrets/package.nix    |   2 +
 pkgs/by-name/di/diceware/package.nix          |   2 +
 pkgs/by-name/di/dinghy/package.nix            |   2 +
 pkgs/by-name/dk/dkimpy/package.nix            |   2 +
 pkgs/by-name/dn/dnf-plugins-core/package.nix  |   2 +
 pkgs/by-name/do/docutils/package.nix          |   2 +
 pkgs/by-name/do/dodgy/package.nix             |   2 +
 pkgs/by-name/do/doit/package.nix              |   2 +
 pkgs/by-name/do/dot2tex/package.nix           |   2 +
 pkgs/by-name/dv/dvc/package.nix               |   2 +
 pkgs/by-name/ea/easyocr/package.nix           |   2 +
 pkgs/by-name/ex/executor/package.nix          |   2 +
 pkgs/by-name/fa/fabric/package.nix            |   2 +
 pkgs/by-name/fi/filecheck/package.nix         |   2 +
 pkgs/by-name/fo/font-v/package.nix            |   2 +
 pkgs/by-name/fo/fontbakery/package.nix        |   2 +
 pkgs/by-name/fo/foxdot/package.nix            |   2 +
 pkgs/by-name/gd/gdown/package.nix             |   2 +
 pkgs/by-name/gh/ghp-import/package.nix        |   2 +
 pkgs/by-name/gh/ghrepo-stats/package.nix      |   2 +
 .../by-name/gi/gibberish-detector/package.nix |   2 +
 pkgs/by-name/gi/gistyc/package.nix            |   2 +
 pkgs/by-name/gi/git-filter-repo/package.nix   |   2 +
 pkgs/by-name/gi/git-revise/package.nix        |   2 +
 pkgs/by-name/gi/github-to-sqlite/package.nix  |   2 +
 .../go/google-compute-engine/package.nix      |   2 +
 pkgs/by-name/gp/gprof2dot/package.nix         |   2 +
 pkgs/by-name/gr/griffe/package.nix            |   2 +
 pkgs/by-name/gr/gruut-ipa/package.nix         |   2 +
 pkgs/by-name/gr/gruut/package.nix             |   2 +
 pkgs/by-name/gv/gvm-tools/package.nix         |   2 +
 pkgs/by-name/ha/hachoir/package.nix           |   2 +
 pkgs/by-name/ha/hassil/package.nix            |   2 +
 pkgs/by-name/hj/hjson/package.nix             |   2 +
 pkgs/by-name/hl/hledger-utils/package.nix     |   2 +
 pkgs/by-name/ho/hocr-tools/package.nix        |   2 +
 pkgs/by-name/hp/hpccm/package.nix             |   2 +
 pkgs/by-name/ht/httpie/package.nix            |   2 +
 pkgs/by-name/hu/humanfriendly/package.nix     |   2 +
 pkgs/by-name/hw/hwi/package.nix               |   2 +
 pkgs/by-name/hy/hy/package.nix                |   2 +
 pkgs/by-name/hy/hyperglot/package.nix         |   2 +
 pkgs/by-name/i-/i-pi/package.nix              |   2 +
 pkgs/by-name/id/idasen/package.nix            |   2 +
 pkgs/by-name/im/img2pdf/package.nix           |   2 +
 pkgs/by-name/in/indexed-bzip2/package.nix     |   2 +
 .../in/intensity-normalization/package.nix    |   2 +
 pkgs/by-name/in/internetarchive/package.nix   |   2 +
 pkgs/by-name/io/iocextract/package.nix        |   2 +
 pkgs/by-name/io/iocsearcher/package.nix       |   2 +
 pkgs/by-name/j2/j2lint/package.nix            |   2 +
 pkgs/by-name/jc/jc/package.nix                |   2 +
 pkgs/by-name/je/jello/package.nix             |   2 +
 .../je/jenkins-job-builder/package.nix        |   2 +
 pkgs/by-name/jp/jpylyzer/package.nix          |   2 +
 pkgs/by-name/js/jsbeautifier/package.nix      |   2 +
 .../js/json-schema-for-humans/package.nix     |   2 +
 pkgs/by-name/ka/kaggle/package.nix            |   2 +
 pkgs/by-name/ke/keepkey-agent/package.nix     |   2 +
 pkgs/by-name/kl/klaus/package.nix             |   2 +
 pkgs/by-name/la/latex2mathml/package.nix      |   2 +
 pkgs/by-name/ld/ldapdomaindump/package.nix    |   2 +
 pkgs/by-name/le/leanblueprint/package.nix     |   2 +
 pkgs/by-name/le/ledger-agent/package.nix      |   2 +
 pkgs/by-name/le/lexicon/package.nix           |   2 +
 pkgs/by-name/li/libfx2/package.nix            |   2 +
 pkgs/by-name/li/libretranslate/package.nix    |   2 +
 pkgs/by-name/li/liquidctl/package.nix         |   2 +
 pkgs/by-name/li/lit/package.nix               |   2 +
 pkgs/by-name/lu/luddite/package.nix           |   2 +
 pkgs/by-name/m2/m2r/package.nix               |   2 +
 pkgs/by-name/ma/maestral/package.nix          |   2 +
 pkgs/by-name/ma/magic-wormhole/package.nix    |   2 +
 pkgs/by-name/ma/magika/package.nix            |   2 +
 pkgs/by-name/ma/marimo/package.nix            |   2 +
 pkgs/by-name/ma/materialx/package.nix         |   2 +
 pkgs/by-name/ma/maubot/package.nix            |   2 +
 pkgs/by-name/mc/mcstatus/package.nix          |   2 +
 pkgs/by-name/md/md2gemini/package.nix         |   2 +
 pkgs/by-name/md/md2pdf/package.nix            |   2 +
 pkgs/by-name/mi/mitmproxy/package.nix         |   2 +
 pkgs/by-name/mk/mkdocs/package.nix            |   2 +
 pkgs/by-name/mo/molbar/package.nix            |   2 +
 pkgs/by-name/mo/molecule/package.nix          |   2 +
 pkgs/by-name/ms/msoffcrypto-tool/package.nix  |   2 +
 pkgs/by-name/my/myfitnesspal/package.nix      |   2 +
 pkgs/by-name/my/mygpoclient/package.nix       |   2 +
 pkgs/by-name/my/mypy-protobuf/package.nix     |   2 +
 pkgs/by-name/my/mypy/package.nix              |   2 +
 pkgs/by-name/na/nanoemoji/package.nix         |   2 +
 .../ni/nix-prefetch-github/package.nix        |   2 +
 pkgs/by-name/ni/nixpkgs-pytools/package.nix   |   2 +
 pkgs/by-name/no/nodepy-runtime/package.nix    |   2 +
 pkgs/by-name/no/notus-scanner/package.nix     |   2 +
 pkgs/by-name/ns/nsz/package.nix               |   2 +
 pkgs/by-name/nt/nth/package.nix               |   2 +
 pkgs/by-name/nw/nwdiag/package.nix            |   2 +
 pkgs/by-name/oc/ocrmypdf/package.nix          |   2 +
 pkgs/by-name/ol/oletools/package.nix          |   2 +
 pkgs/by-name/om/ome_zarr/package.nix          |   2 +
 .../by-name/on/online-judge-tools/package.nix |   2 +
 pkgs/by-name/op/open-interpreter/package.nix  |   2 +
 pkgs/by-name/op/openai-whisper/package.nix    |   2 +
 pkgs/by-name/op/openai/package.nix            |   2 +
 pkgs/by-name/pa/papis/package.nix             |   2 +
 pkgs/by-name/pa/patool/package.nix            |   2 +
 pkgs/by-name/pd/pdb2pqr/package.nix           |   2 +
 pkgs/by-name/pd/pdfminer/package.nix          |   2 +
 pkgs/by-name/ph/philipstv/package.nix         |   2 +
 pkgs/by-name/pi/pijuice/package.nix           |   2 +
 pkgs/by-name/pi/pinboard/package.nix          |   2 +
 pkgs/by-name/pi/pipx/package.nix              |   2 +
 pkgs/by-name/pi/pixcat/package.nix            |   2 +
 pkgs/by-name/pn/pnglatex/package.nix          |   2 +
 pkgs/by-name/po/powerline/package.nix         |   2 +
 pkgs/by-name/pr/protonup-ng/package.nix       |   2 +
 pkgs/by-name/pw/pwntools/package.nix          |   2 +
 pkgs/by-name/py/py-wacz/package.nix           |   2 +
 pkgs/by-name/py/py3dtiles/package.nix         |   2 +
 pkgs/by-name/py/py65/package.nix              |   2 +
 pkgs/by-name/py/py7zr/package.nix             |   2 +
 pkgs/by-name/py/pycflow2dot/package.nix       |   2 +
 pkgs/by-name/py/pycobertura/package.nix       |   2 +
 pkgs/by-name/py/pycoin/package.nix            |   2 +
 pkgs/by-name/py/pycritty/package.nix          |   2 +
 pkgs/by-name/py/pydeps/package.nix            |   2 +
 pkgs/by-name/py/pyinfra/package.nix           |   2 +
 pkgs/by-name/py/pylint/package.nix            |   2 +
 pkgs/by-name/py/pyocd/package.nix             |   2 +
 pkgs/by-name/py/pypass/package.nix            |   2 +
 pkgs/by-name/py/pypiserver/package.nix        |   2 +
 pkgs/by-name/py/pyprof2calltree/package.nix   |   2 +
 pkgs/by-name/py/pyupgrade/package.nix         |   2 +
 pkgs/by-name/py/pywal/package.nix             |   2 +
 pkgs/by-name/ra/rainbowstream/package.nix     |   2 +
 pkgs/by-name/ra/rapidgzip/package.nix         |   2 +
 pkgs/by-name/ra/ratarmount/package.nix        |   2 +
 pkgs/by-name/re/readmdict/package.nix         |   2 +
 pkgs/by-name/re/remarshal/package.nix         |   2 +
 pkgs/by-name/re/reptor/package.nix            |   2 +
 pkgs/by-name/re/reuse/package.nix             |   2 +
 pkgs/by-name/rn/rnginline/package.nix         |   2 +
 pkgs/by-name/ro/ropgadget/package.nix         |   2 +
 pkgs/by-name/rs/rst2pdf/package.nix           |   2 +
 pkgs/by-name/rs/rstcheck/package.nix          |   2 +
 pkgs/by-name/s3/s3-credentials/package.nix    |   2 +
 pkgs/by-name/sa/safety-cli/package.nix        |   2 +
 pkgs/by-name/sc/scalene/package.nix           |   2 +
 pkgs/by-name/sc/scour/package.nix             |   2 +
 pkgs/by-name/sd/sdkmanager/package.nix        |   2 +
 pkgs/by-name/se/seqdiag/package.nix           |   2 +
 pkgs/by-name/se/sev-snp-measure/package.nix   |   2 +
 pkgs/by-name/sh/shaperglot/package.nix        |   2 +
 pkgs/by-name/sh/shiv/package.nix              |   2 +
 pkgs/by-name/si/sieveshell/package.nix        |   2 +
 pkgs/by-name/sl/slither-analyzer/package.nix  |   2 +
 pkgs/by-name/sn/snscrape/package.nix          |   2 +
 pkgs/by-name/so/socialscan/package.nix        |   2 +
 pkgs/by-name/so/solc-select/package.nix       |   2 +
 pkgs/by-name/sp/speedtest-cli/package.nix     |   2 +
 pkgs/by-name/sp/sphinx-autobuild/package.nix  |   2 +
 pkgs/by-name/sp/sphinx-serve/package.nix      |   2 +
 pkgs/by-name/sp/sphinx/package.nix            |   2 +
 pkgs/by-name/sp/spyder/package.nix            |   2 +
 pkgs/by-name/sq/sqlite-utils/package.nix      |   2 +
 pkgs/by-name/sq/sqlmap/package.nix            |   2 +
 pkgs/by-name/st/staticjinja/package.nix       |   2 +
 pkgs/by-name/st/stm32loader/package.nix       |   2 +
 pkgs/by-name/st/streamlit/package.nix         |   2 +
 pkgs/by-name/su/subzerod/package.nix          |   2 +
 pkgs/by-name/sv/svg2tikz/package.nix          |   2 +
 pkgs/by-name/ta/tabview/package.nix           |   2 +
 pkgs/by-name/ta/taxi-cli/package.nix          |   2 +
 .../te/terminaltexteffects/package.nix        |   2 +
 pkgs/by-name/tr/translatepy/package.nix       |   2 +
 pkgs/by-name/tr/trezor-agent/package.nix      |   2 +
 pkgs/by-name/tr/trezorctl/package.nix         |   2 +
 pkgs/by-name/tr/trytond/package.nix           |   2 +
 pkgs/by-name/tt/ttp/package.nix               |   2 +
 pkgs/by-name/tw/twine/package.nix             |   2 +
 pkgs/by-name/ue/ueberzug/package.nix          |   2 +
 pkgs/by-name/uf/ufolint/package.nix           |   2 +
 pkgs/by-name/un/unify/package.nix             |   2 +
 pkgs/by-name/un/unrpa/package.nix             |   2 +
 pkgs/by-name/up/update-dotdee/package.nix     |   2 +
 pkgs/by-name/us/usort/package.nix             |   2 +
 pkgs/by-name/vd/vdirsyncer/package.nix        |   2 +
 pkgs/by-name/vi/virtualenv-clone/package.nix  |   2 +
 pkgs/by-name/vi/virtualenv/package.nix        |   2 +
 pkgs/by-name/vi/vivisect/package.nix          |   2 +
 pkgs/by-name/vn/vncdo/package.nix             |   2 +
 pkgs/by-name/vp/vprof/package.nix             |   2 +
 pkgs/by-name/vy/vyper/package.nix             |   2 +
 pkgs/by-name/we/webssh/package.nix            |   2 +
 pkgs/by-name/wf/wfuzz/package.nix             |   2 +
 pkgs/by-name/wh/whispers/package.nix          |   2 +
 pkgs/by-name/xd/xdot/package.nix              |   2 +
 pkgs/by-name/xk/xkcdpass/package.nix          |   2 +
 pkgs/by-name/xl/xlsx2csv/package.nix          |   2 +
 pkgs/by-name/xm/xml2rfc/package.nix           |   2 +
 pkgs/by-name/ya/yamale/package.nix            |   2 +
 pkgs/by-name/ya/yamllint/package.nix          |   2 +
 pkgs/by-name/ya/yapf/package.nix              |   2 +
 pkgs/by-name/yd/ydiff/package.nix             |   2 +
 pkgs/by-name/yo/youtube-dl-light/package.nix  |   2 +
 pkgs/by-name/yo/youtube-dl/package.nix        |   2 +
 pkgs/top-level/all-packages.nix               | 264 ------------------
 263 files changed, 524 insertions(+), 264 deletions(-)
 create mode 100644 pkgs/by-name/ac/acquire/package.nix
 create mode 100644 pkgs/by-name/ac/actdiag/package.nix
 create mode 100644 pkgs/by-name/ai/aioblescan/package.nix
 create mode 100644 pkgs/by-name/an/ansi2html/package.nix
 create mode 100644 pkgs/by-name/an/ansible-builder/package.nix
 create mode 100644 pkgs/by-name/an/anybadge/package.nix
 create mode 100644 pkgs/by-name/ao/aocd/package.nix
 create mode 100644 pkgs/by-name/ap/apprise/package.nix
 create mode 100644 pkgs/by-name/ar/arelle/package.nix
 create mode 100644 pkgs/by-name/ar/argparse-manpage/package.nix
 create mode 100644 pkgs/by-name/au/auditwheel/package.nix
 create mode 100644 pkgs/by-name/au/autoflake/package.nix
 create mode 100644 pkgs/by-name/aw/aws-adfs/package.nix
 create mode 100644 pkgs/by-name/ba/bandit/package.nix
 create mode 100644 pkgs/by-name/ba/basedmypy/package.nix
 create mode 100644 pkgs/by-name/be/beancount-black/package.nix
 create mode 100644 pkgs/by-name/be/beancount/package.nix
 create mode 100644 pkgs/by-name/be/beancount_2/package.nix
 create mode 100644 pkgs/by-name/be/beanhub-cli/package.nix
 create mode 100644 pkgs/by-name/be/beanquery/package.nix
 create mode 100644 pkgs/by-name/be/beautysh/package.nix
 create mode 100644 pkgs/by-name/be/behave/package.nix
 create mode 100644 pkgs/by-name/bi/biliass/package.nix
 create mode 100644 pkgs/by-name/bl/black-macchiato/package.nix
 create mode 100644 pkgs/by-name/bl/black/package.nix
 create mode 100644 pkgs/by-name/bl/blacken-docs/package.nix
 create mode 100644 pkgs/by-name/bl/blockdiag/package.nix
 create mode 100644 pkgs/by-name/bl/blocksat-cli/package.nix
 create mode 100644 pkgs/by-name/bl/bloodhound-py/package.nix
 create mode 100644 pkgs/by-name/br/breezy/package.nix
 create mode 100644 pkgs/by-name/bu/buildcatrust/package.nix
 create mode 100644 pkgs/by-name/bu/bump2version/package.nix
 create mode 100644 pkgs/by-name/bu/bundlewrap/package.nix
 create mode 100644 pkgs/by-name/cd/cdxj-indexer/package.nix
 create mode 100644 pkgs/by-name/ce/certipy/package.nix
 create mode 100644 pkgs/by-name/cl/cleanit/package.nix
 create mode 100644 pkgs/by-name/cl/clevercsv/package.nix
 create mode 100644 pkgs/by-name/cl/clickgen/package.nix
 create mode 100644 pkgs/by-name/cl/clickhouse-cli/package.nix
 create mode 100644 pkgs/by-name/co/coloredlogs/package.nix
 create mode 100644 pkgs/by-name/co/cookiecutter/package.nix
 create mode 100644 pkgs/by-name/co/corsair/package.nix
 create mode 100644 pkgs/by-name/co/cot/package.nix
 create mode 100644 pkgs/by-name/cr/credstash/package.nix
 create mode 100644 pkgs/by-name/cr/crossplane/package.nix
 create mode 100644 pkgs/by-name/cs/css-html-js-minify/package.nix
 create mode 100644 pkgs/by-name/cs/csv2md/package.nix
 create mode 100644 pkgs/by-name/cv/cve/package.nix
 create mode 100644 pkgs/by-name/da/dataclass-wizard/package.nix
 create mode 100644 pkgs/by-name/da/datalad-gooey/package.nix
 create mode 100644 pkgs/by-name/da/datalad/package.nix
 create mode 100644 pkgs/by-name/da/datasette/package.nix
 create mode 100644 pkgs/by-name/db/dbt/package.nix
 create mode 100644 pkgs/by-name/de/deep-translator/package.nix
 create mode 100644 pkgs/by-name/de/deepdiff/package.nix
 create mode 100644 pkgs/by-name/de/dehinter/package.nix
 create mode 100644 pkgs/by-name/de/detect-secrets/package.nix
 create mode 100644 pkgs/by-name/di/diceware/package.nix
 create mode 100644 pkgs/by-name/di/dinghy/package.nix
 create mode 100644 pkgs/by-name/dk/dkimpy/package.nix
 create mode 100644 pkgs/by-name/dn/dnf-plugins-core/package.nix
 create mode 100644 pkgs/by-name/do/docutils/package.nix
 create mode 100644 pkgs/by-name/do/dodgy/package.nix
 create mode 100644 pkgs/by-name/do/doit/package.nix
 create mode 100644 pkgs/by-name/do/dot2tex/package.nix
 create mode 100644 pkgs/by-name/dv/dvc/package.nix
 create mode 100644 pkgs/by-name/ea/easyocr/package.nix
 create mode 100644 pkgs/by-name/ex/executor/package.nix
 create mode 100644 pkgs/by-name/fa/fabric/package.nix
 create mode 100644 pkgs/by-name/fi/filecheck/package.nix
 create mode 100644 pkgs/by-name/fo/font-v/package.nix
 create mode 100644 pkgs/by-name/fo/fontbakery/package.nix
 create mode 100644 pkgs/by-name/fo/foxdot/package.nix
 create mode 100644 pkgs/by-name/gd/gdown/package.nix
 create mode 100644 pkgs/by-name/gh/ghp-import/package.nix
 create mode 100644 pkgs/by-name/gh/ghrepo-stats/package.nix
 create mode 100644 pkgs/by-name/gi/gibberish-detector/package.nix
 create mode 100644 pkgs/by-name/gi/gistyc/package.nix
 create mode 100644 pkgs/by-name/gi/git-filter-repo/package.nix
 create mode 100644 pkgs/by-name/gi/git-revise/package.nix
 create mode 100644 pkgs/by-name/gi/github-to-sqlite/package.nix
 create mode 100644 pkgs/by-name/go/google-compute-engine/package.nix
 create mode 100644 pkgs/by-name/gp/gprof2dot/package.nix
 create mode 100644 pkgs/by-name/gr/griffe/package.nix
 create mode 100644 pkgs/by-name/gr/gruut-ipa/package.nix
 create mode 100644 pkgs/by-name/gr/gruut/package.nix
 create mode 100644 pkgs/by-name/gv/gvm-tools/package.nix
 create mode 100644 pkgs/by-name/ha/hachoir/package.nix
 create mode 100644 pkgs/by-name/ha/hassil/package.nix
 create mode 100644 pkgs/by-name/hj/hjson/package.nix
 create mode 100644 pkgs/by-name/hl/hledger-utils/package.nix
 create mode 100644 pkgs/by-name/ho/hocr-tools/package.nix
 create mode 100644 pkgs/by-name/hp/hpccm/package.nix
 create mode 100644 pkgs/by-name/ht/httpie/package.nix
 create mode 100644 pkgs/by-name/hu/humanfriendly/package.nix
 create mode 100644 pkgs/by-name/hw/hwi/package.nix
 create mode 100644 pkgs/by-name/hy/hy/package.nix
 create mode 100644 pkgs/by-name/hy/hyperglot/package.nix
 create mode 100644 pkgs/by-name/i-/i-pi/package.nix
 create mode 100644 pkgs/by-name/id/idasen/package.nix
 create mode 100644 pkgs/by-name/im/img2pdf/package.nix
 create mode 100644 pkgs/by-name/in/indexed-bzip2/package.nix
 create mode 100644 pkgs/by-name/in/intensity-normalization/package.nix
 create mode 100644 pkgs/by-name/in/internetarchive/package.nix
 create mode 100644 pkgs/by-name/io/iocextract/package.nix
 create mode 100644 pkgs/by-name/io/iocsearcher/package.nix
 create mode 100644 pkgs/by-name/j2/j2lint/package.nix
 create mode 100644 pkgs/by-name/jc/jc/package.nix
 create mode 100644 pkgs/by-name/je/jello/package.nix
 create mode 100644 pkgs/by-name/je/jenkins-job-builder/package.nix
 create mode 100644 pkgs/by-name/jp/jpylyzer/package.nix
 create mode 100644 pkgs/by-name/js/jsbeautifier/package.nix
 create mode 100644 pkgs/by-name/js/json-schema-for-humans/package.nix
 create mode 100644 pkgs/by-name/ka/kaggle/package.nix
 create mode 100644 pkgs/by-name/ke/keepkey-agent/package.nix
 create mode 100644 pkgs/by-name/kl/klaus/package.nix
 create mode 100644 pkgs/by-name/la/latex2mathml/package.nix
 create mode 100644 pkgs/by-name/ld/ldapdomaindump/package.nix
 create mode 100644 pkgs/by-name/le/leanblueprint/package.nix
 create mode 100644 pkgs/by-name/le/ledger-agent/package.nix
 create mode 100644 pkgs/by-name/le/lexicon/package.nix
 create mode 100644 pkgs/by-name/li/libfx2/package.nix
 create mode 100644 pkgs/by-name/li/libretranslate/package.nix
 create mode 100644 pkgs/by-name/li/liquidctl/package.nix
 create mode 100644 pkgs/by-name/li/lit/package.nix
 create mode 100644 pkgs/by-name/lu/luddite/package.nix
 create mode 100644 pkgs/by-name/m2/m2r/package.nix
 create mode 100644 pkgs/by-name/ma/maestral/package.nix
 create mode 100644 pkgs/by-name/ma/magic-wormhole/package.nix
 create mode 100644 pkgs/by-name/ma/magika/package.nix
 create mode 100644 pkgs/by-name/ma/marimo/package.nix
 create mode 100644 pkgs/by-name/ma/materialx/package.nix
 create mode 100644 pkgs/by-name/ma/maubot/package.nix
 create mode 100644 pkgs/by-name/mc/mcstatus/package.nix
 create mode 100644 pkgs/by-name/md/md2gemini/package.nix
 create mode 100644 pkgs/by-name/md/md2pdf/package.nix
 create mode 100644 pkgs/by-name/mi/mitmproxy/package.nix
 create mode 100644 pkgs/by-name/mk/mkdocs/package.nix
 create mode 100644 pkgs/by-name/mo/molbar/package.nix
 create mode 100644 pkgs/by-name/mo/molecule/package.nix
 create mode 100644 pkgs/by-name/ms/msoffcrypto-tool/package.nix
 create mode 100644 pkgs/by-name/my/myfitnesspal/package.nix
 create mode 100644 pkgs/by-name/my/mygpoclient/package.nix
 create mode 100644 pkgs/by-name/my/mypy-protobuf/package.nix
 create mode 100644 pkgs/by-name/my/mypy/package.nix
 create mode 100644 pkgs/by-name/na/nanoemoji/package.nix
 create mode 100644 pkgs/by-name/ni/nix-prefetch-github/package.nix
 create mode 100644 pkgs/by-name/ni/nixpkgs-pytools/package.nix
 create mode 100644 pkgs/by-name/no/nodepy-runtime/package.nix
 create mode 100644 pkgs/by-name/no/notus-scanner/package.nix
 create mode 100644 pkgs/by-name/ns/nsz/package.nix
 create mode 100644 pkgs/by-name/nt/nth/package.nix
 create mode 100644 pkgs/by-name/nw/nwdiag/package.nix
 create mode 100644 pkgs/by-name/oc/ocrmypdf/package.nix
 create mode 100644 pkgs/by-name/ol/oletools/package.nix
 create mode 100644 pkgs/by-name/om/ome_zarr/package.nix
 create mode 100644 pkgs/by-name/on/online-judge-tools/package.nix
 create mode 100644 pkgs/by-name/op/open-interpreter/package.nix
 create mode 100644 pkgs/by-name/op/openai-whisper/package.nix
 create mode 100644 pkgs/by-name/op/openai/package.nix
 create mode 100644 pkgs/by-name/pa/papis/package.nix
 create mode 100644 pkgs/by-name/pa/patool/package.nix
 create mode 100644 pkgs/by-name/pd/pdb2pqr/package.nix
 create mode 100644 pkgs/by-name/pd/pdfminer/package.nix
 create mode 100644 pkgs/by-name/ph/philipstv/package.nix
 create mode 100644 pkgs/by-name/pi/pijuice/package.nix
 create mode 100644 pkgs/by-name/pi/pinboard/package.nix
 create mode 100644 pkgs/by-name/pi/pipx/package.nix
 create mode 100644 pkgs/by-name/pi/pixcat/package.nix
 create mode 100644 pkgs/by-name/pn/pnglatex/package.nix
 create mode 100644 pkgs/by-name/po/powerline/package.nix
 create mode 100644 pkgs/by-name/pr/protonup-ng/package.nix
 create mode 100644 pkgs/by-name/pw/pwntools/package.nix
 create mode 100644 pkgs/by-name/py/py-wacz/package.nix
 create mode 100644 pkgs/by-name/py/py3dtiles/package.nix
 create mode 100644 pkgs/by-name/py/py65/package.nix
 create mode 100644 pkgs/by-name/py/py7zr/package.nix
 create mode 100644 pkgs/by-name/py/pycflow2dot/package.nix
 create mode 100644 pkgs/by-name/py/pycobertura/package.nix
 create mode 100644 pkgs/by-name/py/pycoin/package.nix
 create mode 100644 pkgs/by-name/py/pycritty/package.nix
 create mode 100644 pkgs/by-name/py/pydeps/package.nix
 create mode 100644 pkgs/by-name/py/pyinfra/package.nix
 create mode 100644 pkgs/by-name/py/pylint/package.nix
 create mode 100644 pkgs/by-name/py/pyocd/package.nix
 create mode 100644 pkgs/by-name/py/pypass/package.nix
 create mode 100644 pkgs/by-name/py/pypiserver/package.nix
 create mode 100644 pkgs/by-name/py/pyprof2calltree/package.nix
 create mode 100644 pkgs/by-name/py/pyupgrade/package.nix
 create mode 100644 pkgs/by-name/py/pywal/package.nix
 create mode 100644 pkgs/by-name/ra/rainbowstream/package.nix
 create mode 100644 pkgs/by-name/ra/rapidgzip/package.nix
 create mode 100644 pkgs/by-name/ra/ratarmount/package.nix
 create mode 100644 pkgs/by-name/re/readmdict/package.nix
 create mode 100644 pkgs/by-name/re/remarshal/package.nix
 create mode 100644 pkgs/by-name/re/reptor/package.nix
 create mode 100644 pkgs/by-name/re/reuse/package.nix
 create mode 100644 pkgs/by-name/rn/rnginline/package.nix
 create mode 100644 pkgs/by-name/ro/ropgadget/package.nix
 create mode 100644 pkgs/by-name/rs/rst2pdf/package.nix
 create mode 100644 pkgs/by-name/rs/rstcheck/package.nix
 create mode 100644 pkgs/by-name/s3/s3-credentials/package.nix
 create mode 100644 pkgs/by-name/sa/safety-cli/package.nix
 create mode 100644 pkgs/by-name/sc/scalene/package.nix
 create mode 100644 pkgs/by-name/sc/scour/package.nix
 create mode 100644 pkgs/by-name/sd/sdkmanager/package.nix
 create mode 100644 pkgs/by-name/se/seqdiag/package.nix
 create mode 100644 pkgs/by-name/se/sev-snp-measure/package.nix
 create mode 100644 pkgs/by-name/sh/shaperglot/package.nix
 create mode 100644 pkgs/by-name/sh/shiv/package.nix
 create mode 100644 pkgs/by-name/si/sieveshell/package.nix
 create mode 100644 pkgs/by-name/sl/slither-analyzer/package.nix
 create mode 100644 pkgs/by-name/sn/snscrape/package.nix
 create mode 100644 pkgs/by-name/so/socialscan/package.nix
 create mode 100644 pkgs/by-name/so/solc-select/package.nix
 create mode 100644 pkgs/by-name/sp/speedtest-cli/package.nix
 create mode 100644 pkgs/by-name/sp/sphinx-autobuild/package.nix
 create mode 100644 pkgs/by-name/sp/sphinx-serve/package.nix
 create mode 100644 pkgs/by-name/sp/sphinx/package.nix
 create mode 100644 pkgs/by-name/sp/spyder/package.nix
 create mode 100644 pkgs/by-name/sq/sqlite-utils/package.nix
 create mode 100644 pkgs/by-name/sq/sqlmap/package.nix
 create mode 100644 pkgs/by-name/st/staticjinja/package.nix
 create mode 100644 pkgs/by-name/st/stm32loader/package.nix
 create mode 100644 pkgs/by-name/st/streamlit/package.nix
 create mode 100644 pkgs/by-name/su/subzerod/package.nix
 create mode 100644 pkgs/by-name/sv/svg2tikz/package.nix
 create mode 100644 pkgs/by-name/ta/tabview/package.nix
 create mode 100644 pkgs/by-name/ta/taxi-cli/package.nix
 create mode 100644 pkgs/by-name/te/terminaltexteffects/package.nix
 create mode 100644 pkgs/by-name/tr/translatepy/package.nix
 create mode 100644 pkgs/by-name/tr/trezor-agent/package.nix
 create mode 100644 pkgs/by-name/tr/trezorctl/package.nix
 create mode 100644 pkgs/by-name/tr/trytond/package.nix
 create mode 100644 pkgs/by-name/tt/ttp/package.nix
 create mode 100644 pkgs/by-name/tw/twine/package.nix
 create mode 100644 pkgs/by-name/ue/ueberzug/package.nix
 create mode 100644 pkgs/by-name/uf/ufolint/package.nix
 create mode 100644 pkgs/by-name/un/unify/package.nix
 create mode 100644 pkgs/by-name/un/unrpa/package.nix
 create mode 100644 pkgs/by-name/up/update-dotdee/package.nix
 create mode 100644 pkgs/by-name/us/usort/package.nix
 create mode 100644 pkgs/by-name/vd/vdirsyncer/package.nix
 create mode 100644 pkgs/by-name/vi/virtualenv-clone/package.nix
 create mode 100644 pkgs/by-name/vi/virtualenv/package.nix
 create mode 100644 pkgs/by-name/vi/vivisect/package.nix
 create mode 100644 pkgs/by-name/vn/vncdo/package.nix
 create mode 100644 pkgs/by-name/vp/vprof/package.nix
 create mode 100644 pkgs/by-name/vy/vyper/package.nix
 create mode 100644 pkgs/by-name/we/webssh/package.nix
 create mode 100644 pkgs/by-name/wf/wfuzz/package.nix
 create mode 100644 pkgs/by-name/wh/whispers/package.nix
 create mode 100644 pkgs/by-name/xd/xdot/package.nix
 create mode 100644 pkgs/by-name/xk/xkcdpass/package.nix
 create mode 100644 pkgs/by-name/xl/xlsx2csv/package.nix
 create mode 100644 pkgs/by-name/xm/xml2rfc/package.nix
 create mode 100644 pkgs/by-name/ya/yamale/package.nix
 create mode 100644 pkgs/by-name/ya/yamllint/package.nix
 create mode 100644 pkgs/by-name/ya/yapf/package.nix
 create mode 100644 pkgs/by-name/yd/ydiff/package.nix
 create mode 100644 pkgs/by-name/yo/youtube-dl-light/package.nix
 create mode 100644 pkgs/by-name/yo/youtube-dl/package.nix

diff --git a/pkgs/by-name/ac/acquire/package.nix b/pkgs/by-name/ac/acquire/package.nix
new file mode 100644
index 000000000000..71c320386e03
--- /dev/null
+++ b/pkgs/by-name/ac/acquire/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.acquire
diff --git a/pkgs/by-name/ac/actdiag/package.nix b/pkgs/by-name/ac/actdiag/package.nix
new file mode 100644
index 000000000000..9ee4baace9fd
--- /dev/null
+++ b/pkgs/by-name/ac/actdiag/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.actdiag
diff --git a/pkgs/by-name/ai/aioblescan/package.nix b/pkgs/by-name/ai/aioblescan/package.nix
new file mode 100644
index 000000000000..f5a18e3b8bd9
--- /dev/null
+++ b/pkgs/by-name/ai/aioblescan/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.aioblescan
diff --git a/pkgs/by-name/an/ansi2html/package.nix b/pkgs/by-name/an/ansi2html/package.nix
new file mode 100644
index 000000000000..87bb17f8db14
--- /dev/null
+++ b/pkgs/by-name/an/ansi2html/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ansi2html
diff --git a/pkgs/by-name/an/ansible-builder/package.nix b/pkgs/by-name/an/ansible-builder/package.nix
new file mode 100644
index 000000000000..bee22c451dab
--- /dev/null
+++ b/pkgs/by-name/an/ansible-builder/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ansible-builder
diff --git a/pkgs/by-name/an/anybadge/package.nix b/pkgs/by-name/an/anybadge/package.nix
new file mode 100644
index 000000000000..d885af0e8953
--- /dev/null
+++ b/pkgs/by-name/an/anybadge/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.anybadge
diff --git a/pkgs/by-name/ao/aocd/package.nix b/pkgs/by-name/ao/aocd/package.nix
new file mode 100644
index 000000000000..6f8a616e8159
--- /dev/null
+++ b/pkgs/by-name/ao/aocd/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.aocd
diff --git a/pkgs/by-name/ap/apprise/package.nix b/pkgs/by-name/ap/apprise/package.nix
new file mode 100644
index 000000000000..a94ce59a012c
--- /dev/null
+++ b/pkgs/by-name/ap/apprise/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.apprise
diff --git a/pkgs/by-name/ar/arelle/package.nix b/pkgs/by-name/ar/arelle/package.nix
new file mode 100644
index 000000000000..f101020fdd62
--- /dev/null
+++ b/pkgs/by-name/ar/arelle/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.arelle
diff --git a/pkgs/by-name/ar/argparse-manpage/package.nix b/pkgs/by-name/ar/argparse-manpage/package.nix
new file mode 100644
index 000000000000..c6c400b849f9
--- /dev/null
+++ b/pkgs/by-name/ar/argparse-manpage/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.argparse-manpage
diff --git a/pkgs/by-name/au/auditwheel/package.nix b/pkgs/by-name/au/auditwheel/package.nix
new file mode 100644
index 000000000000..8f8790fc256f
--- /dev/null
+++ b/pkgs/by-name/au/auditwheel/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.auditwheel
diff --git a/pkgs/by-name/au/autoflake/package.nix b/pkgs/by-name/au/autoflake/package.nix
new file mode 100644
index 000000000000..1ed3610be511
--- /dev/null
+++ b/pkgs/by-name/au/autoflake/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.autoflake
diff --git a/pkgs/by-name/aw/aws-adfs/package.nix b/pkgs/by-name/aw/aws-adfs/package.nix
new file mode 100644
index 000000000000..275406d29adb
--- /dev/null
+++ b/pkgs/by-name/aw/aws-adfs/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.aws-adfs
diff --git a/pkgs/by-name/ba/bandit/package.nix b/pkgs/by-name/ba/bandit/package.nix
new file mode 100644
index 000000000000..8174f08d3747
--- /dev/null
+++ b/pkgs/by-name/ba/bandit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.bandit
diff --git a/pkgs/by-name/ba/basedmypy/package.nix b/pkgs/by-name/ba/basedmypy/package.nix
new file mode 100644
index 000000000000..e375dbaacf32
--- /dev/null
+++ b/pkgs/by-name/ba/basedmypy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.basedmypy
diff --git a/pkgs/by-name/be/beancount-black/package.nix b/pkgs/by-name/be/beancount-black/package.nix
new file mode 100644
index 000000000000..8723f0b25291
--- /dev/null
+++ b/pkgs/by-name/be/beancount-black/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.beancount-black
diff --git a/pkgs/by-name/be/beancount/package.nix b/pkgs/by-name/be/beancount/package.nix
new file mode 100644
index 000000000000..ce0d40738fc9
--- /dev/null
+++ b/pkgs/by-name/be/beancount/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.beancount
diff --git a/pkgs/by-name/be/beancount_2/package.nix b/pkgs/by-name/be/beancount_2/package.nix
new file mode 100644
index 000000000000..3f3a0406c990
--- /dev/null
+++ b/pkgs/by-name/be/beancount_2/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.beancount_2
diff --git a/pkgs/by-name/be/beanhub-cli/package.nix b/pkgs/by-name/be/beanhub-cli/package.nix
new file mode 100644
index 000000000000..972ae174389c
--- /dev/null
+++ b/pkgs/by-name/be/beanhub-cli/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.beanhub-cli
diff --git a/pkgs/by-name/be/beanquery/package.nix b/pkgs/by-name/be/beanquery/package.nix
new file mode 100644
index 000000000000..baee584b69a8
--- /dev/null
+++ b/pkgs/by-name/be/beanquery/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.beanquery
diff --git a/pkgs/by-name/be/beautysh/package.nix b/pkgs/by-name/be/beautysh/package.nix
new file mode 100644
index 000000000000..e0e43ecf3250
--- /dev/null
+++ b/pkgs/by-name/be/beautysh/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.beautysh
diff --git a/pkgs/by-name/be/behave/package.nix b/pkgs/by-name/be/behave/package.nix
new file mode 100644
index 000000000000..83f7ef98fca7
--- /dev/null
+++ b/pkgs/by-name/be/behave/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.behave
diff --git a/pkgs/by-name/bi/biliass/package.nix b/pkgs/by-name/bi/biliass/package.nix
new file mode 100644
index 000000000000..9376093d859a
--- /dev/null
+++ b/pkgs/by-name/bi/biliass/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.biliass
diff --git a/pkgs/by-name/bl/black-macchiato/package.nix b/pkgs/by-name/bl/black-macchiato/package.nix
new file mode 100644
index 000000000000..459400efce31
--- /dev/null
+++ b/pkgs/by-name/bl/black-macchiato/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.black-macchiato
diff --git a/pkgs/by-name/bl/black/package.nix b/pkgs/by-name/bl/black/package.nix
new file mode 100644
index 000000000000..e00295407149
--- /dev/null
+++ b/pkgs/by-name/bl/black/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.black
diff --git a/pkgs/by-name/bl/blacken-docs/package.nix b/pkgs/by-name/bl/blacken-docs/package.nix
new file mode 100644
index 000000000000..18cc4d481f95
--- /dev/null
+++ b/pkgs/by-name/bl/blacken-docs/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.blacken-docs
diff --git a/pkgs/by-name/bl/blockdiag/package.nix b/pkgs/by-name/bl/blockdiag/package.nix
new file mode 100644
index 000000000000..f0a4102e98d4
--- /dev/null
+++ b/pkgs/by-name/bl/blockdiag/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.blockdiag
diff --git a/pkgs/by-name/bl/blocksat-cli/package.nix b/pkgs/by-name/bl/blocksat-cli/package.nix
new file mode 100644
index 000000000000..de227e1a1b91
--- /dev/null
+++ b/pkgs/by-name/bl/blocksat-cli/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.blocksat-cli
diff --git a/pkgs/by-name/bl/bloodhound-py/package.nix b/pkgs/by-name/bl/bloodhound-py/package.nix
new file mode 100644
index 000000000000..d47b1648d410
--- /dev/null
+++ b/pkgs/by-name/bl/bloodhound-py/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.bloodhound-py
diff --git a/pkgs/by-name/br/breezy/package.nix b/pkgs/by-name/br/breezy/package.nix
new file mode 100644
index 000000000000..d26cb8e85829
--- /dev/null
+++ b/pkgs/by-name/br/breezy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.breezy
diff --git a/pkgs/by-name/bu/buildcatrust/package.nix b/pkgs/by-name/bu/buildcatrust/package.nix
new file mode 100644
index 000000000000..a46ca2fdb960
--- /dev/null
+++ b/pkgs/by-name/bu/buildcatrust/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.buildcatrust
diff --git a/pkgs/by-name/bu/bump2version/package.nix b/pkgs/by-name/bu/bump2version/package.nix
new file mode 100644
index 000000000000..f40e463a6683
--- /dev/null
+++ b/pkgs/by-name/bu/bump2version/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.bump2version
diff --git a/pkgs/by-name/bu/bundlewrap/package.nix b/pkgs/by-name/bu/bundlewrap/package.nix
new file mode 100644
index 000000000000..884dec2e671e
--- /dev/null
+++ b/pkgs/by-name/bu/bundlewrap/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.bundlewrap
diff --git a/pkgs/by-name/cd/cdxj-indexer/package.nix b/pkgs/by-name/cd/cdxj-indexer/package.nix
new file mode 100644
index 000000000000..2e96c3ad536b
--- /dev/null
+++ b/pkgs/by-name/cd/cdxj-indexer/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.cdxj-indexer
diff --git a/pkgs/by-name/ce/certipy/package.nix b/pkgs/by-name/ce/certipy/package.nix
new file mode 100644
index 000000000000..fe5d1d3fabe5
--- /dev/null
+++ b/pkgs/by-name/ce/certipy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.certipy-ad
diff --git a/pkgs/by-name/cl/cleanit/package.nix b/pkgs/by-name/cl/cleanit/package.nix
new file mode 100644
index 000000000000..41672f2be949
--- /dev/null
+++ b/pkgs/by-name/cl/cleanit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.cleanit
diff --git a/pkgs/by-name/cl/clevercsv/package.nix b/pkgs/by-name/cl/clevercsv/package.nix
new file mode 100644
index 000000000000..a5f18de4f841
--- /dev/null
+++ b/pkgs/by-name/cl/clevercsv/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.clevercsv
diff --git a/pkgs/by-name/cl/clickgen/package.nix b/pkgs/by-name/cl/clickgen/package.nix
new file mode 100644
index 000000000000..61cd08e532f2
--- /dev/null
+++ b/pkgs/by-name/cl/clickgen/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.clickgen
diff --git a/pkgs/by-name/cl/clickhouse-cli/package.nix b/pkgs/by-name/cl/clickhouse-cli/package.nix
new file mode 100644
index 000000000000..02096ce4e5ad
--- /dev/null
+++ b/pkgs/by-name/cl/clickhouse-cli/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.clickhouse-cli
diff --git a/pkgs/by-name/co/coloredlogs/package.nix b/pkgs/by-name/co/coloredlogs/package.nix
new file mode 100644
index 000000000000..6fb922164bff
--- /dev/null
+++ b/pkgs/by-name/co/coloredlogs/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.coloredlogs
diff --git a/pkgs/by-name/co/cookiecutter/package.nix b/pkgs/by-name/co/cookiecutter/package.nix
new file mode 100644
index 000000000000..240d1e3339c6
--- /dev/null
+++ b/pkgs/by-name/co/cookiecutter/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.cookiecutter
diff --git a/pkgs/by-name/co/corsair/package.nix b/pkgs/by-name/co/corsair/package.nix
new file mode 100644
index 000000000000..d0dd2110eb4e
--- /dev/null
+++ b/pkgs/by-name/co/corsair/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.corsair-scan
diff --git a/pkgs/by-name/co/cot/package.nix b/pkgs/by-name/co/cot/package.nix
new file mode 100644
index 000000000000..afb9c2c82dec
--- /dev/null
+++ b/pkgs/by-name/co/cot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.cot
diff --git a/pkgs/by-name/cr/credstash/package.nix b/pkgs/by-name/cr/credstash/package.nix
new file mode 100644
index 000000000000..6819fd51bae7
--- /dev/null
+++ b/pkgs/by-name/cr/credstash/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.credstash
diff --git a/pkgs/by-name/cr/crossplane/package.nix b/pkgs/by-name/cr/crossplane/package.nix
new file mode 100644
index 000000000000..96a26b1b41cd
--- /dev/null
+++ b/pkgs/by-name/cr/crossplane/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.crossplane
diff --git a/pkgs/by-name/cs/css-html-js-minify/package.nix b/pkgs/by-name/cs/css-html-js-minify/package.nix
new file mode 100644
index 000000000000..20977efd155e
--- /dev/null
+++ b/pkgs/by-name/cs/css-html-js-minify/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.css-html-js-minify
diff --git a/pkgs/by-name/cs/csv2md/package.nix b/pkgs/by-name/cs/csv2md/package.nix
new file mode 100644
index 000000000000..f978373057e5
--- /dev/null
+++ b/pkgs/by-name/cs/csv2md/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.csv2md
diff --git a/pkgs/by-name/cv/cve/package.nix b/pkgs/by-name/cv/cve/package.nix
new file mode 100644
index 000000000000..f3aa573f50b0
--- /dev/null
+++ b/pkgs/by-name/cv/cve/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.cvelib
diff --git a/pkgs/by-name/da/dataclass-wizard/package.nix b/pkgs/by-name/da/dataclass-wizard/package.nix
new file mode 100644
index 000000000000..6622f0babcb4
--- /dev/null
+++ b/pkgs/by-name/da/dataclass-wizard/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dataclass-wizard
diff --git a/pkgs/by-name/da/datalad-gooey/package.nix b/pkgs/by-name/da/datalad-gooey/package.nix
new file mode 100644
index 000000000000..0fb75e8589c9
--- /dev/null
+++ b/pkgs/by-name/da/datalad-gooey/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.datalad-gooey
diff --git a/pkgs/by-name/da/datalad/package.nix b/pkgs/by-name/da/datalad/package.nix
new file mode 100644
index 000000000000..2dfd17dea48c
--- /dev/null
+++ b/pkgs/by-name/da/datalad/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.datalad
diff --git a/pkgs/by-name/da/datasette/package.nix b/pkgs/by-name/da/datasette/package.nix
new file mode 100644
index 000000000000..507ad77f986d
--- /dev/null
+++ b/pkgs/by-name/da/datasette/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.datasette
diff --git a/pkgs/by-name/db/dbt/package.nix b/pkgs/by-name/db/dbt/package.nix
new file mode 100644
index 000000000000..232fe777cb74
--- /dev/null
+++ b/pkgs/by-name/db/dbt/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dbt-core
diff --git a/pkgs/by-name/de/deep-translator/package.nix b/pkgs/by-name/de/deep-translator/package.nix
new file mode 100644
index 000000000000..dd03a58b5a0a
--- /dev/null
+++ b/pkgs/by-name/de/deep-translator/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.deep-translator
diff --git a/pkgs/by-name/de/deepdiff/package.nix b/pkgs/by-name/de/deepdiff/package.nix
new file mode 100644
index 000000000000..983d4f7013b7
--- /dev/null
+++ b/pkgs/by-name/de/deepdiff/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.deepdiff
diff --git a/pkgs/by-name/de/dehinter/package.nix b/pkgs/by-name/de/dehinter/package.nix
new file mode 100644
index 000000000000..f501cdb6158e
--- /dev/null
+++ b/pkgs/by-name/de/dehinter/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dehinter
diff --git a/pkgs/by-name/de/detect-secrets/package.nix b/pkgs/by-name/de/detect-secrets/package.nix
new file mode 100644
index 000000000000..9fa2dc48622b
--- /dev/null
+++ b/pkgs/by-name/de/detect-secrets/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.detect-secrets
diff --git a/pkgs/by-name/di/diceware/package.nix b/pkgs/by-name/di/diceware/package.nix
new file mode 100644
index 000000000000..01b5787c8f54
--- /dev/null
+++ b/pkgs/by-name/di/diceware/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.diceware
diff --git a/pkgs/by-name/di/dinghy/package.nix b/pkgs/by-name/di/dinghy/package.nix
new file mode 100644
index 000000000000..2370ed125e2e
--- /dev/null
+++ b/pkgs/by-name/di/dinghy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dinghy
diff --git a/pkgs/by-name/dk/dkimpy/package.nix b/pkgs/by-name/dk/dkimpy/package.nix
new file mode 100644
index 000000000000..908255c6ad0f
--- /dev/null
+++ b/pkgs/by-name/dk/dkimpy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dkimpy
diff --git a/pkgs/by-name/dn/dnf-plugins-core/package.nix b/pkgs/by-name/dn/dnf-plugins-core/package.nix
new file mode 100644
index 000000000000..23dce706682e
--- /dev/null
+++ b/pkgs/by-name/dn/dnf-plugins-core/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dnf-plugins-core
diff --git a/pkgs/by-name/do/docutils/package.nix b/pkgs/by-name/do/docutils/package.nix
new file mode 100644
index 000000000000..d1a49d5ec958
--- /dev/null
+++ b/pkgs/by-name/do/docutils/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.docutils
diff --git a/pkgs/by-name/do/dodgy/package.nix b/pkgs/by-name/do/dodgy/package.nix
new file mode 100644
index 000000000000..f1b705e6002c
--- /dev/null
+++ b/pkgs/by-name/do/dodgy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dodgy
diff --git a/pkgs/by-name/do/doit/package.nix b/pkgs/by-name/do/doit/package.nix
new file mode 100644
index 000000000000..95f58b1e31b9
--- /dev/null
+++ b/pkgs/by-name/do/doit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.doit
diff --git a/pkgs/by-name/do/dot2tex/package.nix b/pkgs/by-name/do/dot2tex/package.nix
new file mode 100644
index 000000000000..5f0d409aa5aa
--- /dev/null
+++ b/pkgs/by-name/do/dot2tex/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dot2tex
diff --git a/pkgs/by-name/dv/dvc/package.nix b/pkgs/by-name/dv/dvc/package.nix
new file mode 100644
index 000000000000..a190651c4d64
--- /dev/null
+++ b/pkgs/by-name/dv/dvc/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dvc
diff --git a/pkgs/by-name/ea/easyocr/package.nix b/pkgs/by-name/ea/easyocr/package.nix
new file mode 100644
index 000000000000..bf772f2dd96c
--- /dev/null
+++ b/pkgs/by-name/ea/easyocr/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.easyocr
diff --git a/pkgs/by-name/ex/executor/package.nix b/pkgs/by-name/ex/executor/package.nix
new file mode 100644
index 000000000000..5826ac5ff779
--- /dev/null
+++ b/pkgs/by-name/ex/executor/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.executor
diff --git a/pkgs/by-name/fa/fabric/package.nix b/pkgs/by-name/fa/fabric/package.nix
new file mode 100644
index 000000000000..73fff55da001
--- /dev/null
+++ b/pkgs/by-name/fa/fabric/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.fabric
diff --git a/pkgs/by-name/fi/filecheck/package.nix b/pkgs/by-name/fi/filecheck/package.nix
new file mode 100644
index 000000000000..117d656778ed
--- /dev/null
+++ b/pkgs/by-name/fi/filecheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.filecheck
diff --git a/pkgs/by-name/fo/font-v/package.nix b/pkgs/by-name/fo/font-v/package.nix
new file mode 100644
index 000000000000..7d2d609dbfed
--- /dev/null
+++ b/pkgs/by-name/fo/font-v/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.font-v
diff --git a/pkgs/by-name/fo/fontbakery/package.nix b/pkgs/by-name/fo/fontbakery/package.nix
new file mode 100644
index 000000000000..2283a19d73ff
--- /dev/null
+++ b/pkgs/by-name/fo/fontbakery/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.fontbakery
diff --git a/pkgs/by-name/fo/foxdot/package.nix b/pkgs/by-name/fo/foxdot/package.nix
new file mode 100644
index 000000000000..e4620adf015d
--- /dev/null
+++ b/pkgs/by-name/fo/foxdot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.foxdot
diff --git a/pkgs/by-name/gd/gdown/package.nix b/pkgs/by-name/gd/gdown/package.nix
new file mode 100644
index 000000000000..b9c980a42b8e
--- /dev/null
+++ b/pkgs/by-name/gd/gdown/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gdown
diff --git a/pkgs/by-name/gh/ghp-import/package.nix b/pkgs/by-name/gh/ghp-import/package.nix
new file mode 100644
index 000000000000..b483ec5e1013
--- /dev/null
+++ b/pkgs/by-name/gh/ghp-import/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ghp-import
diff --git a/pkgs/by-name/gh/ghrepo-stats/package.nix b/pkgs/by-name/gh/ghrepo-stats/package.nix
new file mode 100644
index 000000000000..6d5694d01650
--- /dev/null
+++ b/pkgs/by-name/gh/ghrepo-stats/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ghrepo-stats
diff --git a/pkgs/by-name/gi/gibberish-detector/package.nix b/pkgs/by-name/gi/gibberish-detector/package.nix
new file mode 100644
index 000000000000..2d29ce4bab65
--- /dev/null
+++ b/pkgs/by-name/gi/gibberish-detector/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gibberish-detector
diff --git a/pkgs/by-name/gi/gistyc/package.nix b/pkgs/by-name/gi/gistyc/package.nix
new file mode 100644
index 000000000000..49b28667fee5
--- /dev/null
+++ b/pkgs/by-name/gi/gistyc/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gistyc
diff --git a/pkgs/by-name/gi/git-filter-repo/package.nix b/pkgs/by-name/gi/git-filter-repo/package.nix
new file mode 100644
index 000000000000..66b5242c5301
--- /dev/null
+++ b/pkgs/by-name/gi/git-filter-repo/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.git-filter-repo
diff --git a/pkgs/by-name/gi/git-revise/package.nix b/pkgs/by-name/gi/git-revise/package.nix
new file mode 100644
index 000000000000..cb91d0e1e2a7
--- /dev/null
+++ b/pkgs/by-name/gi/git-revise/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.git-revise
diff --git a/pkgs/by-name/gi/github-to-sqlite/package.nix b/pkgs/by-name/gi/github-to-sqlite/package.nix
new file mode 100644
index 000000000000..1e38738867b8
--- /dev/null
+++ b/pkgs/by-name/gi/github-to-sqlite/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.github-to-sqlite
diff --git a/pkgs/by-name/go/google-compute-engine/package.nix b/pkgs/by-name/go/google-compute-engine/package.nix
new file mode 100644
index 000000000000..0c113363c5e0
--- /dev/null
+++ b/pkgs/by-name/go/google-compute-engine/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.google-compute-engine
diff --git a/pkgs/by-name/gp/gprof2dot/package.nix b/pkgs/by-name/gp/gprof2dot/package.nix
new file mode 100644
index 000000000000..bb8a699ce1aa
--- /dev/null
+++ b/pkgs/by-name/gp/gprof2dot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gprof2dot
diff --git a/pkgs/by-name/gr/griffe/package.nix b/pkgs/by-name/gr/griffe/package.nix
new file mode 100644
index 000000000000..3231799055f7
--- /dev/null
+++ b/pkgs/by-name/gr/griffe/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.griffe
diff --git a/pkgs/by-name/gr/gruut-ipa/package.nix b/pkgs/by-name/gr/gruut-ipa/package.nix
new file mode 100644
index 000000000000..a11b81abf34e
--- /dev/null
+++ b/pkgs/by-name/gr/gruut-ipa/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gruut-ipa
diff --git a/pkgs/by-name/gr/gruut/package.nix b/pkgs/by-name/gr/gruut/package.nix
new file mode 100644
index 000000000000..62fad2d6e0e1
--- /dev/null
+++ b/pkgs/by-name/gr/gruut/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gruut
diff --git a/pkgs/by-name/gv/gvm-tools/package.nix b/pkgs/by-name/gv/gvm-tools/package.nix
new file mode 100644
index 000000000000..60008492e5e0
--- /dev/null
+++ b/pkgs/by-name/gv/gvm-tools/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.gvm-tools
diff --git a/pkgs/by-name/ha/hachoir/package.nix b/pkgs/by-name/ha/hachoir/package.nix
new file mode 100644
index 000000000000..ca4ec5ac3b29
--- /dev/null
+++ b/pkgs/by-name/ha/hachoir/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hachoir
diff --git a/pkgs/by-name/ha/hassil/package.nix b/pkgs/by-name/ha/hassil/package.nix
new file mode 100644
index 000000000000..189c842d549e
--- /dev/null
+++ b/pkgs/by-name/ha/hassil/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hassil
diff --git a/pkgs/by-name/hj/hjson/package.nix b/pkgs/by-name/hj/hjson/package.nix
new file mode 100644
index 000000000000..8193431d12f3
--- /dev/null
+++ b/pkgs/by-name/hj/hjson/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hjson
diff --git a/pkgs/by-name/hl/hledger-utils/package.nix b/pkgs/by-name/hl/hledger-utils/package.nix
new file mode 100644
index 000000000000..aa5a8d496422
--- /dev/null
+++ b/pkgs/by-name/hl/hledger-utils/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hledger-utils
diff --git a/pkgs/by-name/ho/hocr-tools/package.nix b/pkgs/by-name/ho/hocr-tools/package.nix
new file mode 100644
index 000000000000..08a28e3834ed
--- /dev/null
+++ b/pkgs/by-name/ho/hocr-tools/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hocr-tools
diff --git a/pkgs/by-name/hp/hpccm/package.nix b/pkgs/by-name/hp/hpccm/package.nix
new file mode 100644
index 000000000000..a7f7746046eb
--- /dev/null
+++ b/pkgs/by-name/hp/hpccm/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hpccm
diff --git a/pkgs/by-name/ht/httpie/package.nix b/pkgs/by-name/ht/httpie/package.nix
new file mode 100644
index 000000000000..1dd8f8b59d47
--- /dev/null
+++ b/pkgs/by-name/ht/httpie/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.httpie
diff --git a/pkgs/by-name/hu/humanfriendly/package.nix b/pkgs/by-name/hu/humanfriendly/package.nix
new file mode 100644
index 000000000000..9ff0891a6e41
--- /dev/null
+++ b/pkgs/by-name/hu/humanfriendly/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.humanfriendly
diff --git a/pkgs/by-name/hw/hwi/package.nix b/pkgs/by-name/hw/hwi/package.nix
new file mode 100644
index 000000000000..7eb2591295c8
--- /dev/null
+++ b/pkgs/by-name/hw/hwi/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hwi
diff --git a/pkgs/by-name/hy/hy/package.nix b/pkgs/by-name/hy/hy/package.nix
new file mode 100644
index 000000000000..575063ffc88a
--- /dev/null
+++ b/pkgs/by-name/hy/hy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hy
diff --git a/pkgs/by-name/hy/hyperglot/package.nix b/pkgs/by-name/hy/hyperglot/package.nix
new file mode 100644
index 000000000000..0a7dad66477f
--- /dev/null
+++ b/pkgs/by-name/hy/hyperglot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.hyperglot
diff --git a/pkgs/by-name/i-/i-pi/package.nix b/pkgs/by-name/i-/i-pi/package.nix
new file mode 100644
index 000000000000..81d4006f8197
--- /dev/null
+++ b/pkgs/by-name/i-/i-pi/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.i-pi
diff --git a/pkgs/by-name/id/idasen/package.nix b/pkgs/by-name/id/idasen/package.nix
new file mode 100644
index 000000000000..b37ab6cc97bb
--- /dev/null
+++ b/pkgs/by-name/id/idasen/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.idasen
diff --git a/pkgs/by-name/im/img2pdf/package.nix b/pkgs/by-name/im/img2pdf/package.nix
new file mode 100644
index 000000000000..d48b0c007818
--- /dev/null
+++ b/pkgs/by-name/im/img2pdf/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.img2pdf
diff --git a/pkgs/by-name/in/indexed-bzip2/package.nix b/pkgs/by-name/in/indexed-bzip2/package.nix
new file mode 100644
index 000000000000..bc21999be072
--- /dev/null
+++ b/pkgs/by-name/in/indexed-bzip2/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.indexed-bzip2
diff --git a/pkgs/by-name/in/intensity-normalization/package.nix b/pkgs/by-name/in/intensity-normalization/package.nix
new file mode 100644
index 000000000000..9e02d1f05014
--- /dev/null
+++ b/pkgs/by-name/in/intensity-normalization/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.intensity-normalization
diff --git a/pkgs/by-name/in/internetarchive/package.nix b/pkgs/by-name/in/internetarchive/package.nix
new file mode 100644
index 000000000000..4c95a37b9552
--- /dev/null
+++ b/pkgs/by-name/in/internetarchive/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.internetarchive
diff --git a/pkgs/by-name/io/iocextract/package.nix b/pkgs/by-name/io/iocextract/package.nix
new file mode 100644
index 000000000000..663e50205ca3
--- /dev/null
+++ b/pkgs/by-name/io/iocextract/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.iocextract
diff --git a/pkgs/by-name/io/iocsearcher/package.nix b/pkgs/by-name/io/iocsearcher/package.nix
new file mode 100644
index 000000000000..74aea19db619
--- /dev/null
+++ b/pkgs/by-name/io/iocsearcher/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.iocsearcher
diff --git a/pkgs/by-name/j2/j2lint/package.nix b/pkgs/by-name/j2/j2lint/package.nix
new file mode 100644
index 000000000000..4d49ebeadfa2
--- /dev/null
+++ b/pkgs/by-name/j2/j2lint/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.j2lint
diff --git a/pkgs/by-name/jc/jc/package.nix b/pkgs/by-name/jc/jc/package.nix
new file mode 100644
index 000000000000..861337c34335
--- /dev/null
+++ b/pkgs/by-name/jc/jc/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.jc
diff --git a/pkgs/by-name/je/jello/package.nix b/pkgs/by-name/je/jello/package.nix
new file mode 100644
index 000000000000..6dd8b3d581dd
--- /dev/null
+++ b/pkgs/by-name/je/jello/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.jello
diff --git a/pkgs/by-name/je/jenkins-job-builder/package.nix b/pkgs/by-name/je/jenkins-job-builder/package.nix
new file mode 100644
index 000000000000..e93569067318
--- /dev/null
+++ b/pkgs/by-name/je/jenkins-job-builder/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.jenkins-job-builder
diff --git a/pkgs/by-name/jp/jpylyzer/package.nix b/pkgs/by-name/jp/jpylyzer/package.nix
new file mode 100644
index 000000000000..9c17d8bf17c4
--- /dev/null
+++ b/pkgs/by-name/jp/jpylyzer/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.jpylyzer
diff --git a/pkgs/by-name/js/jsbeautifier/package.nix b/pkgs/by-name/js/jsbeautifier/package.nix
new file mode 100644
index 000000000000..c583e50a427f
--- /dev/null
+++ b/pkgs/by-name/js/jsbeautifier/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.jsbeautifier
diff --git a/pkgs/by-name/js/json-schema-for-humans/package.nix b/pkgs/by-name/js/json-schema-for-humans/package.nix
new file mode 100644
index 000000000000..89e4eebb9cc9
--- /dev/null
+++ b/pkgs/by-name/js/json-schema-for-humans/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.json-schema-for-humans
diff --git a/pkgs/by-name/ka/kaggle/package.nix b/pkgs/by-name/ka/kaggle/package.nix
new file mode 100644
index 000000000000..d624d1335436
--- /dev/null
+++ b/pkgs/by-name/ka/kaggle/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.kaggle
diff --git a/pkgs/by-name/ke/keepkey-agent/package.nix b/pkgs/by-name/ke/keepkey-agent/package.nix
new file mode 100644
index 000000000000..bd72eaee0319
--- /dev/null
+++ b/pkgs/by-name/ke/keepkey-agent/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.keepkey-agent
diff --git a/pkgs/by-name/kl/klaus/package.nix b/pkgs/by-name/kl/klaus/package.nix
new file mode 100644
index 000000000000..ccf625657d40
--- /dev/null
+++ b/pkgs/by-name/kl/klaus/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.klaus
diff --git a/pkgs/by-name/la/latex2mathml/package.nix b/pkgs/by-name/la/latex2mathml/package.nix
new file mode 100644
index 000000000000..1c97119e2422
--- /dev/null
+++ b/pkgs/by-name/la/latex2mathml/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.latex2mathml
diff --git a/pkgs/by-name/ld/ldapdomaindump/package.nix b/pkgs/by-name/ld/ldapdomaindump/package.nix
new file mode 100644
index 000000000000..52c22eb02de2
--- /dev/null
+++ b/pkgs/by-name/ld/ldapdomaindump/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ldapdomaindump
diff --git a/pkgs/by-name/le/leanblueprint/package.nix b/pkgs/by-name/le/leanblueprint/package.nix
new file mode 100644
index 000000000000..f9189d3e3ea7
--- /dev/null
+++ b/pkgs/by-name/le/leanblueprint/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.leanblueprint
diff --git a/pkgs/by-name/le/ledger-agent/package.nix b/pkgs/by-name/le/ledger-agent/package.nix
new file mode 100644
index 000000000000..b6d6c942517e
--- /dev/null
+++ b/pkgs/by-name/le/ledger-agent/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ledger-agent
diff --git a/pkgs/by-name/le/lexicon/package.nix b/pkgs/by-name/le/lexicon/package.nix
new file mode 100644
index 000000000000..7b2b6f8594a5
--- /dev/null
+++ b/pkgs/by-name/le/lexicon/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.dns-lexicon
diff --git a/pkgs/by-name/li/libfx2/package.nix b/pkgs/by-name/li/libfx2/package.nix
new file mode 100644
index 000000000000..ea444d735dcc
--- /dev/null
+++ b/pkgs/by-name/li/libfx2/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.fx2
diff --git a/pkgs/by-name/li/libretranslate/package.nix b/pkgs/by-name/li/libretranslate/package.nix
new file mode 100644
index 000000000000..905fabd246a3
--- /dev/null
+++ b/pkgs/by-name/li/libretranslate/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.libretranslate
diff --git a/pkgs/by-name/li/liquidctl/package.nix b/pkgs/by-name/li/liquidctl/package.nix
new file mode 100644
index 000000000000..db1b01cddc0b
--- /dev/null
+++ b/pkgs/by-name/li/liquidctl/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.liquidctl
diff --git a/pkgs/by-name/li/lit/package.nix b/pkgs/by-name/li/lit/package.nix
new file mode 100644
index 000000000000..8202a196c55c
--- /dev/null
+++ b/pkgs/by-name/li/lit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.lit
diff --git a/pkgs/by-name/lu/luddite/package.nix b/pkgs/by-name/lu/luddite/package.nix
new file mode 100644
index 000000000000..5e2038a486a1
--- /dev/null
+++ b/pkgs/by-name/lu/luddite/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.luddite
diff --git a/pkgs/by-name/m2/m2r/package.nix b/pkgs/by-name/m2/m2r/package.nix
new file mode 100644
index 000000000000..e5fe31b21589
--- /dev/null
+++ b/pkgs/by-name/m2/m2r/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.m2r
diff --git a/pkgs/by-name/ma/maestral/package.nix b/pkgs/by-name/ma/maestral/package.nix
new file mode 100644
index 000000000000..668bace5af72
--- /dev/null
+++ b/pkgs/by-name/ma/maestral/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.maestral
diff --git a/pkgs/by-name/ma/magic-wormhole/package.nix b/pkgs/by-name/ma/magic-wormhole/package.nix
new file mode 100644
index 000000000000..82ca82caeee3
--- /dev/null
+++ b/pkgs/by-name/ma/magic-wormhole/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.magic-wormhole
diff --git a/pkgs/by-name/ma/magika/package.nix b/pkgs/by-name/ma/magika/package.nix
new file mode 100644
index 000000000000..3d7f3a88b2de
--- /dev/null
+++ b/pkgs/by-name/ma/magika/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.magika
diff --git a/pkgs/by-name/ma/marimo/package.nix b/pkgs/by-name/ma/marimo/package.nix
new file mode 100644
index 000000000000..064ea6e4c9e6
--- /dev/null
+++ b/pkgs/by-name/ma/marimo/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.marimo
diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
new file mode 100644
index 000000000000..ed4ac761651c
--- /dev/null
+++ b/pkgs/by-name/ma/materialx/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.materialx
diff --git a/pkgs/by-name/ma/maubot/package.nix b/pkgs/by-name/ma/maubot/package.nix
new file mode 100644
index 000000000000..023e6a32926b
--- /dev/null
+++ b/pkgs/by-name/ma/maubot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.maubot
diff --git a/pkgs/by-name/mc/mcstatus/package.nix b/pkgs/by-name/mc/mcstatus/package.nix
new file mode 100644
index 000000000000..fb4cb8463ab0
--- /dev/null
+++ b/pkgs/by-name/mc/mcstatus/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.mcstatus
diff --git a/pkgs/by-name/md/md2gemini/package.nix b/pkgs/by-name/md/md2gemini/package.nix
new file mode 100644
index 000000000000..2c9b5d59595c
--- /dev/null
+++ b/pkgs/by-name/md/md2gemini/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.md2gemini
diff --git a/pkgs/by-name/md/md2pdf/package.nix b/pkgs/by-name/md/md2pdf/package.nix
new file mode 100644
index 000000000000..cb1adfa6cdb8
--- /dev/null
+++ b/pkgs/by-name/md/md2pdf/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.md2pdf
diff --git a/pkgs/by-name/mi/mitmproxy/package.nix b/pkgs/by-name/mi/mitmproxy/package.nix
new file mode 100644
index 000000000000..098ac5ad7a26
--- /dev/null
+++ b/pkgs/by-name/mi/mitmproxy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.mitmproxy
diff --git a/pkgs/by-name/mk/mkdocs/package.nix b/pkgs/by-name/mk/mkdocs/package.nix
new file mode 100644
index 000000000000..5c854e58040d
--- /dev/null
+++ b/pkgs/by-name/mk/mkdocs/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.mkdocs
diff --git a/pkgs/by-name/mo/molbar/package.nix b/pkgs/by-name/mo/molbar/package.nix
new file mode 100644
index 000000000000..57588d8f7417
--- /dev/null
+++ b/pkgs/by-name/mo/molbar/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.molbar
diff --git a/pkgs/by-name/mo/molecule/package.nix b/pkgs/by-name/mo/molecule/package.nix
new file mode 100644
index 000000000000..4ca73bbbd644
--- /dev/null
+++ b/pkgs/by-name/mo/molecule/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.molecule
diff --git a/pkgs/by-name/ms/msoffcrypto-tool/package.nix b/pkgs/by-name/ms/msoffcrypto-tool/package.nix
new file mode 100644
index 000000000000..2d0ba289033e
--- /dev/null
+++ b/pkgs/by-name/ms/msoffcrypto-tool/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.msoffcrypto-tool
diff --git a/pkgs/by-name/my/myfitnesspal/package.nix b/pkgs/by-name/my/myfitnesspal/package.nix
new file mode 100644
index 000000000000..d7a10cb75c9c
--- /dev/null
+++ b/pkgs/by-name/my/myfitnesspal/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.myfitnesspal
diff --git a/pkgs/by-name/my/mygpoclient/package.nix b/pkgs/by-name/my/mygpoclient/package.nix
new file mode 100644
index 000000000000..f5ecf2181adf
--- /dev/null
+++ b/pkgs/by-name/my/mygpoclient/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.mygpoclient
diff --git a/pkgs/by-name/my/mypy-protobuf/package.nix b/pkgs/by-name/my/mypy-protobuf/package.nix
new file mode 100644
index 000000000000..f70b474c98ce
--- /dev/null
+++ b/pkgs/by-name/my/mypy-protobuf/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.mypy-protobuf
diff --git a/pkgs/by-name/my/mypy/package.nix b/pkgs/by-name/my/mypy/package.nix
new file mode 100644
index 000000000000..291d975fb816
--- /dev/null
+++ b/pkgs/by-name/my/mypy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.mypy
diff --git a/pkgs/by-name/na/nanoemoji/package.nix b/pkgs/by-name/na/nanoemoji/package.nix
new file mode 100644
index 000000000000..e87b4d9a9919
--- /dev/null
+++ b/pkgs/by-name/na/nanoemoji/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.nanoemoji
diff --git a/pkgs/by-name/ni/nix-prefetch-github/package.nix b/pkgs/by-name/ni/nix-prefetch-github/package.nix
new file mode 100644
index 000000000000..b9993bb422f3
--- /dev/null
+++ b/pkgs/by-name/ni/nix-prefetch-github/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.nix-prefetch-github
diff --git a/pkgs/by-name/ni/nixpkgs-pytools/package.nix b/pkgs/by-name/ni/nixpkgs-pytools/package.nix
new file mode 100644
index 000000000000..0aec4bbce503
--- /dev/null
+++ b/pkgs/by-name/ni/nixpkgs-pytools/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.nixpkgs-pytools
diff --git a/pkgs/by-name/no/nodepy-runtime/package.nix b/pkgs/by-name/no/nodepy-runtime/package.nix
new file mode 100644
index 000000000000..93cec0021334
--- /dev/null
+++ b/pkgs/by-name/no/nodepy-runtime/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.nodepy-runtime
diff --git a/pkgs/by-name/no/notus-scanner/package.nix b/pkgs/by-name/no/notus-scanner/package.nix
new file mode 100644
index 000000000000..b66a9352d8cd
--- /dev/null
+++ b/pkgs/by-name/no/notus-scanner/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.notus-scanner
diff --git a/pkgs/by-name/ns/nsz/package.nix b/pkgs/by-name/ns/nsz/package.nix
new file mode 100644
index 000000000000..35eef0bd98cf
--- /dev/null
+++ b/pkgs/by-name/ns/nsz/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.nsz
diff --git a/pkgs/by-name/nt/nth/package.nix b/pkgs/by-name/nt/nth/package.nix
new file mode 100644
index 000000000000..1db7f025ee28
--- /dev/null
+++ b/pkgs/by-name/nt/nth/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.name-that-hash
diff --git a/pkgs/by-name/nw/nwdiag/package.nix b/pkgs/by-name/nw/nwdiag/package.nix
new file mode 100644
index 000000000000..eb0fbb5116e1
--- /dev/null
+++ b/pkgs/by-name/nw/nwdiag/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.nwdiag
diff --git a/pkgs/by-name/oc/ocrmypdf/package.nix b/pkgs/by-name/oc/ocrmypdf/package.nix
new file mode 100644
index 000000000000..3ccc0fbfc209
--- /dev/null
+++ b/pkgs/by-name/oc/ocrmypdf/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ocrmypdf
diff --git a/pkgs/by-name/ol/oletools/package.nix b/pkgs/by-name/ol/oletools/package.nix
new file mode 100644
index 000000000000..e31a355d1a38
--- /dev/null
+++ b/pkgs/by-name/ol/oletools/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.oletools
diff --git a/pkgs/by-name/om/ome_zarr/package.nix b/pkgs/by-name/om/ome_zarr/package.nix
new file mode 100644
index 000000000000..6e29675a9ce3
--- /dev/null
+++ b/pkgs/by-name/om/ome_zarr/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ome-zarr
diff --git a/pkgs/by-name/on/online-judge-tools/package.nix b/pkgs/by-name/on/online-judge-tools/package.nix
new file mode 100644
index 000000000000..531535d8e09c
--- /dev/null
+++ b/pkgs/by-name/on/online-judge-tools/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.online-judge-tools
diff --git a/pkgs/by-name/op/open-interpreter/package.nix b/pkgs/by-name/op/open-interpreter/package.nix
new file mode 100644
index 000000000000..b529dbb29125
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.open-interpreter
diff --git a/pkgs/by-name/op/openai-whisper/package.nix b/pkgs/by-name/op/openai-whisper/package.nix
new file mode 100644
index 000000000000..5be020aeccb4
--- /dev/null
+++ b/pkgs/by-name/op/openai-whisper/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.openai-whisper
diff --git a/pkgs/by-name/op/openai/package.nix b/pkgs/by-name/op/openai/package.nix
new file mode 100644
index 000000000000..87e91fab3e35
--- /dev/null
+++ b/pkgs/by-name/op/openai/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.openai
diff --git a/pkgs/by-name/pa/papis/package.nix b/pkgs/by-name/pa/papis/package.nix
new file mode 100644
index 000000000000..9f666a1fb9a1
--- /dev/null
+++ b/pkgs/by-name/pa/papis/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.papis
diff --git a/pkgs/by-name/pa/patool/package.nix b/pkgs/by-name/pa/patool/package.nix
new file mode 100644
index 000000000000..adc3a660c5ac
--- /dev/null
+++ b/pkgs/by-name/pa/patool/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.patool
diff --git a/pkgs/by-name/pd/pdb2pqr/package.nix b/pkgs/by-name/pd/pdb2pqr/package.nix
new file mode 100644
index 000000000000..98badc121c00
--- /dev/null
+++ b/pkgs/by-name/pd/pdb2pqr/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pdb2pqr
diff --git a/pkgs/by-name/pd/pdfminer/package.nix b/pkgs/by-name/pd/pdfminer/package.nix
new file mode 100644
index 000000000000..c503a50fb805
--- /dev/null
+++ b/pkgs/by-name/pd/pdfminer/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pdfminer-six
diff --git a/pkgs/by-name/ph/philipstv/package.nix b/pkgs/by-name/ph/philipstv/package.nix
new file mode 100644
index 000000000000..6743030d0456
--- /dev/null
+++ b/pkgs/by-name/ph/philipstv/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.philipstv
diff --git a/pkgs/by-name/pi/pijuice/package.nix b/pkgs/by-name/pi/pijuice/package.nix
new file mode 100644
index 000000000000..fface3b1f47d
--- /dev/null
+++ b/pkgs/by-name/pi/pijuice/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pijuice
diff --git a/pkgs/by-name/pi/pinboard/package.nix b/pkgs/by-name/pi/pinboard/package.nix
new file mode 100644
index 000000000000..a06e1c49443e
--- /dev/null
+++ b/pkgs/by-name/pi/pinboard/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pinboard
diff --git a/pkgs/by-name/pi/pipx/package.nix b/pkgs/by-name/pi/pipx/package.nix
new file mode 100644
index 000000000000..54e28efc3211
--- /dev/null
+++ b/pkgs/by-name/pi/pipx/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pipx
diff --git a/pkgs/by-name/pi/pixcat/package.nix b/pkgs/by-name/pi/pixcat/package.nix
new file mode 100644
index 000000000000..90fa4dc133c7
--- /dev/null
+++ b/pkgs/by-name/pi/pixcat/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pixcat
diff --git a/pkgs/by-name/pn/pnglatex/package.nix b/pkgs/by-name/pn/pnglatex/package.nix
new file mode 100644
index 000000000000..eaa9bb7ea18f
--- /dev/null
+++ b/pkgs/by-name/pn/pnglatex/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pnglatex
diff --git a/pkgs/by-name/po/powerline/package.nix b/pkgs/by-name/po/powerline/package.nix
new file mode 100644
index 000000000000..fd50ebc9eecf
--- /dev/null
+++ b/pkgs/by-name/po/powerline/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.powerline
diff --git a/pkgs/by-name/pr/protonup-ng/package.nix b/pkgs/by-name/pr/protonup-ng/package.nix
new file mode 100644
index 000000000000..a40ac55b24c3
--- /dev/null
+++ b/pkgs/by-name/pr/protonup-ng/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.protonup-ng
diff --git a/pkgs/by-name/pw/pwntools/package.nix b/pkgs/by-name/pw/pwntools/package.nix
new file mode 100644
index 000000000000..25acdd606cb1
--- /dev/null
+++ b/pkgs/by-name/pw/pwntools/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pwntools
diff --git a/pkgs/by-name/py/py-wacz/package.nix b/pkgs/by-name/py/py-wacz/package.nix
new file mode 100644
index 000000000000..8cf2c76964eb
--- /dev/null
+++ b/pkgs/by-name/py/py-wacz/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.wacz
diff --git a/pkgs/by-name/py/py3dtiles/package.nix b/pkgs/by-name/py/py3dtiles/package.nix
new file mode 100644
index 000000000000..69426d3fbaf6
--- /dev/null
+++ b/pkgs/by-name/py/py3dtiles/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.py3dtiles
diff --git a/pkgs/by-name/py/py65/package.nix b/pkgs/by-name/py/py65/package.nix
new file mode 100644
index 000000000000..691b714ba847
--- /dev/null
+++ b/pkgs/by-name/py/py65/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.py65
diff --git a/pkgs/by-name/py/py7zr/package.nix b/pkgs/by-name/py/py7zr/package.nix
new file mode 100644
index 000000000000..b505d63e725d
--- /dev/null
+++ b/pkgs/by-name/py/py7zr/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.py7zr
diff --git a/pkgs/by-name/py/pycflow2dot/package.nix b/pkgs/by-name/py/pycflow2dot/package.nix
new file mode 100644
index 000000000000..7c2ce1d3d67a
--- /dev/null
+++ b/pkgs/by-name/py/pycflow2dot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pycflow2dot
diff --git a/pkgs/by-name/py/pycobertura/package.nix b/pkgs/by-name/py/pycobertura/package.nix
new file mode 100644
index 000000000000..b5aa4552e1c8
--- /dev/null
+++ b/pkgs/by-name/py/pycobertura/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pycobertura
diff --git a/pkgs/by-name/py/pycoin/package.nix b/pkgs/by-name/py/pycoin/package.nix
new file mode 100644
index 000000000000..3f2361ab2537
--- /dev/null
+++ b/pkgs/by-name/py/pycoin/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pycoin
diff --git a/pkgs/by-name/py/pycritty/package.nix b/pkgs/by-name/py/pycritty/package.nix
new file mode 100644
index 000000000000..f2fbaa68063f
--- /dev/null
+++ b/pkgs/by-name/py/pycritty/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pycritty
diff --git a/pkgs/by-name/py/pydeps/package.nix b/pkgs/by-name/py/pydeps/package.nix
new file mode 100644
index 000000000000..a524116644ad
--- /dev/null
+++ b/pkgs/by-name/py/pydeps/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pydeps
diff --git a/pkgs/by-name/py/pyinfra/package.nix b/pkgs/by-name/py/pyinfra/package.nix
new file mode 100644
index 000000000000..6019065b2560
--- /dev/null
+++ b/pkgs/by-name/py/pyinfra/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pyinfra
diff --git a/pkgs/by-name/py/pylint/package.nix b/pkgs/by-name/py/pylint/package.nix
new file mode 100644
index 000000000000..5e33a6810a88
--- /dev/null
+++ b/pkgs/by-name/py/pylint/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pylint
diff --git a/pkgs/by-name/py/pyocd/package.nix b/pkgs/by-name/py/pyocd/package.nix
new file mode 100644
index 000000000000..419f3100a560
--- /dev/null
+++ b/pkgs/by-name/py/pyocd/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pyocd
diff --git a/pkgs/by-name/py/pypass/package.nix b/pkgs/by-name/py/pypass/package.nix
new file mode 100644
index 000000000000..ea7410c738e7
--- /dev/null
+++ b/pkgs/by-name/py/pypass/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pypass
diff --git a/pkgs/by-name/py/pypiserver/package.nix b/pkgs/by-name/py/pypiserver/package.nix
new file mode 100644
index 000000000000..f9610dbda18e
--- /dev/null
+++ b/pkgs/by-name/py/pypiserver/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pypiserver
diff --git a/pkgs/by-name/py/pyprof2calltree/package.nix b/pkgs/by-name/py/pyprof2calltree/package.nix
new file mode 100644
index 000000000000..1053132d5aa6
--- /dev/null
+++ b/pkgs/by-name/py/pyprof2calltree/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pyprof2calltree
diff --git a/pkgs/by-name/py/pyupgrade/package.nix b/pkgs/by-name/py/pyupgrade/package.nix
new file mode 100644
index 000000000000..d7f1a28cb4f5
--- /dev/null
+++ b/pkgs/by-name/py/pyupgrade/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pyupgrade
diff --git a/pkgs/by-name/py/pywal/package.nix b/pkgs/by-name/py/pywal/package.nix
new file mode 100644
index 000000000000..2577c2d6498e
--- /dev/null
+++ b/pkgs/by-name/py/pywal/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.pywal
diff --git a/pkgs/by-name/ra/rainbowstream/package.nix b/pkgs/by-name/ra/rainbowstream/package.nix
new file mode 100644
index 000000000000..1dae7dbe4a20
--- /dev/null
+++ b/pkgs/by-name/ra/rainbowstream/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.rainbowstream
diff --git a/pkgs/by-name/ra/rapidgzip/package.nix b/pkgs/by-name/ra/rapidgzip/package.nix
new file mode 100644
index 000000000000..2e277a8fdac5
--- /dev/null
+++ b/pkgs/by-name/ra/rapidgzip/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.rapidgzip
diff --git a/pkgs/by-name/ra/ratarmount/package.nix b/pkgs/by-name/ra/ratarmount/package.nix
new file mode 100644
index 000000000000..4aa95c7d1a50
--- /dev/null
+++ b/pkgs/by-name/ra/ratarmount/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ratarmount
diff --git a/pkgs/by-name/re/readmdict/package.nix b/pkgs/by-name/re/readmdict/package.nix
new file mode 100644
index 000000000000..7887ee726b68
--- /dev/null
+++ b/pkgs/by-name/re/readmdict/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.readmdict
diff --git a/pkgs/by-name/re/remarshal/package.nix b/pkgs/by-name/re/remarshal/package.nix
new file mode 100644
index 000000000000..4144f473afce
--- /dev/null
+++ b/pkgs/by-name/re/remarshal/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.remarshal
diff --git a/pkgs/by-name/re/reptor/package.nix b/pkgs/by-name/re/reptor/package.nix
new file mode 100644
index 000000000000..ea25e816acec
--- /dev/null
+++ b/pkgs/by-name/re/reptor/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.reptor
diff --git a/pkgs/by-name/re/reuse/package.nix b/pkgs/by-name/re/reuse/package.nix
new file mode 100644
index 000000000000..2daff96b48e3
--- /dev/null
+++ b/pkgs/by-name/re/reuse/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.reuse
diff --git a/pkgs/by-name/rn/rnginline/package.nix b/pkgs/by-name/rn/rnginline/package.nix
new file mode 100644
index 000000000000..faa8947f54c6
--- /dev/null
+++ b/pkgs/by-name/rn/rnginline/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.rnginline
diff --git a/pkgs/by-name/ro/ropgadget/package.nix b/pkgs/by-name/ro/ropgadget/package.nix
new file mode 100644
index 000000000000..a6e52ab524ac
--- /dev/null
+++ b/pkgs/by-name/ro/ropgadget/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ropgadget
diff --git a/pkgs/by-name/rs/rst2pdf/package.nix b/pkgs/by-name/rs/rst2pdf/package.nix
new file mode 100644
index 000000000000..177918e65930
--- /dev/null
+++ b/pkgs/by-name/rs/rst2pdf/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.rst2pdf
diff --git a/pkgs/by-name/rs/rstcheck/package.nix b/pkgs/by-name/rs/rstcheck/package.nix
new file mode 100644
index 000000000000..e0c553bd0a9c
--- /dev/null
+++ b/pkgs/by-name/rs/rstcheck/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.rstcheck
diff --git a/pkgs/by-name/s3/s3-credentials/package.nix b/pkgs/by-name/s3/s3-credentials/package.nix
new file mode 100644
index 000000000000..6090eb589a84
--- /dev/null
+++ b/pkgs/by-name/s3/s3-credentials/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.s3-credentials
diff --git a/pkgs/by-name/sa/safety-cli/package.nix b/pkgs/by-name/sa/safety-cli/package.nix
new file mode 100644
index 000000000000..86a4f47fa851
--- /dev/null
+++ b/pkgs/by-name/sa/safety-cli/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.safety
diff --git a/pkgs/by-name/sc/scalene/package.nix b/pkgs/by-name/sc/scalene/package.nix
new file mode 100644
index 000000000000..b8c30ceab623
--- /dev/null
+++ b/pkgs/by-name/sc/scalene/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.scalene
diff --git a/pkgs/by-name/sc/scour/package.nix b/pkgs/by-name/sc/scour/package.nix
new file mode 100644
index 000000000000..79014e45b04e
--- /dev/null
+++ b/pkgs/by-name/sc/scour/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.scour
diff --git a/pkgs/by-name/sd/sdkmanager/package.nix b/pkgs/by-name/sd/sdkmanager/package.nix
new file mode 100644
index 000000000000..dddbdd23eed5
--- /dev/null
+++ b/pkgs/by-name/sd/sdkmanager/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.sdkmanager
diff --git a/pkgs/by-name/se/seqdiag/package.nix b/pkgs/by-name/se/seqdiag/package.nix
new file mode 100644
index 000000000000..9caca1451879
--- /dev/null
+++ b/pkgs/by-name/se/seqdiag/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.seqdiag
diff --git a/pkgs/by-name/se/sev-snp-measure/package.nix b/pkgs/by-name/se/sev-snp-measure/package.nix
new file mode 100644
index 000000000000..a257e7ba5e68
--- /dev/null
+++ b/pkgs/by-name/se/sev-snp-measure/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.sev-snp-measure
diff --git a/pkgs/by-name/sh/shaperglot/package.nix b/pkgs/by-name/sh/shaperglot/package.nix
new file mode 100644
index 000000000000..eccc798201a4
--- /dev/null
+++ b/pkgs/by-name/sh/shaperglot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.shaperglot
diff --git a/pkgs/by-name/sh/shiv/package.nix b/pkgs/by-name/sh/shiv/package.nix
new file mode 100644
index 000000000000..5457c05e3f91
--- /dev/null
+++ b/pkgs/by-name/sh/shiv/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.shiv
diff --git a/pkgs/by-name/si/sieveshell/package.nix b/pkgs/by-name/si/sieveshell/package.nix
new file mode 100644
index 000000000000..29d5d41f5581
--- /dev/null
+++ b/pkgs/by-name/si/sieveshell/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.managesieve
diff --git a/pkgs/by-name/sl/slither-analyzer/package.nix b/pkgs/by-name/sl/slither-analyzer/package.nix
new file mode 100644
index 000000000000..15c0efdf951c
--- /dev/null
+++ b/pkgs/by-name/sl/slither-analyzer/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.slither-analyzer
diff --git a/pkgs/by-name/sn/snscrape/package.nix b/pkgs/by-name/sn/snscrape/package.nix
new file mode 100644
index 000000000000..2d6855a246d2
--- /dev/null
+++ b/pkgs/by-name/sn/snscrape/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.snscrape
diff --git a/pkgs/by-name/so/socialscan/package.nix b/pkgs/by-name/so/socialscan/package.nix
new file mode 100644
index 000000000000..dd778c1dffae
--- /dev/null
+++ b/pkgs/by-name/so/socialscan/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.socialscan
diff --git a/pkgs/by-name/so/solc-select/package.nix b/pkgs/by-name/so/solc-select/package.nix
new file mode 100644
index 000000000000..8aa7ff077fe4
--- /dev/null
+++ b/pkgs/by-name/so/solc-select/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.solc-select
diff --git a/pkgs/by-name/sp/speedtest-cli/package.nix b/pkgs/by-name/sp/speedtest-cli/package.nix
new file mode 100644
index 000000000000..0dd21796ef0a
--- /dev/null
+++ b/pkgs/by-name/sp/speedtest-cli/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.speedtest-cli
diff --git a/pkgs/by-name/sp/sphinx-autobuild/package.nix b/pkgs/by-name/sp/sphinx-autobuild/package.nix
new file mode 100644
index 000000000000..70223ef5469c
--- /dev/null
+++ b/pkgs/by-name/sp/sphinx-autobuild/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.sphinx-autobuild
diff --git a/pkgs/by-name/sp/sphinx-serve/package.nix b/pkgs/by-name/sp/sphinx-serve/package.nix
new file mode 100644
index 000000000000..2c7b6d91e20d
--- /dev/null
+++ b/pkgs/by-name/sp/sphinx-serve/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.sphinx-serve
diff --git a/pkgs/by-name/sp/sphinx/package.nix b/pkgs/by-name/sp/sphinx/package.nix
new file mode 100644
index 000000000000..65e832a3fa58
--- /dev/null
+++ b/pkgs/by-name/sp/sphinx/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.sphinx
diff --git a/pkgs/by-name/sp/spyder/package.nix b/pkgs/by-name/sp/spyder/package.nix
new file mode 100644
index 000000000000..40592cc55cd0
--- /dev/null
+++ b/pkgs/by-name/sp/spyder/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.spyder
diff --git a/pkgs/by-name/sq/sqlite-utils/package.nix b/pkgs/by-name/sq/sqlite-utils/package.nix
new file mode 100644
index 000000000000..06987b9ee218
--- /dev/null
+++ b/pkgs/by-name/sq/sqlite-utils/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.sqlite-utils
diff --git a/pkgs/by-name/sq/sqlmap/package.nix b/pkgs/by-name/sq/sqlmap/package.nix
new file mode 100644
index 000000000000..d88fd3205485
--- /dev/null
+++ b/pkgs/by-name/sq/sqlmap/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.sqlmap
diff --git a/pkgs/by-name/st/staticjinja/package.nix b/pkgs/by-name/st/staticjinja/package.nix
new file mode 100644
index 000000000000..194306472115
--- /dev/null
+++ b/pkgs/by-name/st/staticjinja/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.staticjinja
diff --git a/pkgs/by-name/st/stm32loader/package.nix b/pkgs/by-name/st/stm32loader/package.nix
new file mode 100644
index 000000000000..f0413ddfc3fe
--- /dev/null
+++ b/pkgs/by-name/st/stm32loader/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.stm32loader
diff --git a/pkgs/by-name/st/streamlit/package.nix b/pkgs/by-name/st/streamlit/package.nix
new file mode 100644
index 000000000000..d74c1a9bf9e2
--- /dev/null
+++ b/pkgs/by-name/st/streamlit/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.streamlit
diff --git a/pkgs/by-name/su/subzerod/package.nix b/pkgs/by-name/su/subzerod/package.nix
new file mode 100644
index 000000000000..1210e977b613
--- /dev/null
+++ b/pkgs/by-name/su/subzerod/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.subzerod
diff --git a/pkgs/by-name/sv/svg2tikz/package.nix b/pkgs/by-name/sv/svg2tikz/package.nix
new file mode 100644
index 000000000000..9f097cbbcd60
--- /dev/null
+++ b/pkgs/by-name/sv/svg2tikz/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.svg2tikz
diff --git a/pkgs/by-name/ta/tabview/package.nix b/pkgs/by-name/ta/tabview/package.nix
new file mode 100644
index 000000000000..933e82d27e62
--- /dev/null
+++ b/pkgs/by-name/ta/tabview/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.tabview
diff --git a/pkgs/by-name/ta/taxi-cli/package.nix b/pkgs/by-name/ta/taxi-cli/package.nix
new file mode 100644
index 000000000000..c05406e046ca
--- /dev/null
+++ b/pkgs/by-name/ta/taxi-cli/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.taxi
diff --git a/pkgs/by-name/te/terminaltexteffects/package.nix b/pkgs/by-name/te/terminaltexteffects/package.nix
new file mode 100644
index 000000000000..02878736f489
--- /dev/null
+++ b/pkgs/by-name/te/terminaltexteffects/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.terminaltexteffects
diff --git a/pkgs/by-name/tr/translatepy/package.nix b/pkgs/by-name/tr/translatepy/package.nix
new file mode 100644
index 000000000000..a8c792d1728f
--- /dev/null
+++ b/pkgs/by-name/tr/translatepy/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.translatepy
diff --git a/pkgs/by-name/tr/trezor-agent/package.nix b/pkgs/by-name/tr/trezor-agent/package.nix
new file mode 100644
index 000000000000..62e9fd23a1fd
--- /dev/null
+++ b/pkgs/by-name/tr/trezor-agent/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.trezor-agent
diff --git a/pkgs/by-name/tr/trezorctl/package.nix b/pkgs/by-name/tr/trezorctl/package.nix
new file mode 100644
index 000000000000..fef6a50dd138
--- /dev/null
+++ b/pkgs/by-name/tr/trezorctl/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.trezor
diff --git a/pkgs/by-name/tr/trytond/package.nix b/pkgs/by-name/tr/trytond/package.nix
new file mode 100644
index 000000000000..80d581169a13
--- /dev/null
+++ b/pkgs/by-name/tr/trytond/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.trytond
diff --git a/pkgs/by-name/tt/ttp/package.nix b/pkgs/by-name/tt/ttp/package.nix
new file mode 100644
index 000000000000..e5ccf5e37a57
--- /dev/null
+++ b/pkgs/by-name/tt/ttp/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ttp
diff --git a/pkgs/by-name/tw/twine/package.nix b/pkgs/by-name/tw/twine/package.nix
new file mode 100644
index 000000000000..7a088701d109
--- /dev/null
+++ b/pkgs/by-name/tw/twine/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.twine
diff --git a/pkgs/by-name/ue/ueberzug/package.nix b/pkgs/by-name/ue/ueberzug/package.nix
new file mode 100644
index 000000000000..36539534a6f2
--- /dev/null
+++ b/pkgs/by-name/ue/ueberzug/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ueberzug
diff --git a/pkgs/by-name/uf/ufolint/package.nix b/pkgs/by-name/uf/ufolint/package.nix
new file mode 100644
index 000000000000..933c8d5219dd
--- /dev/null
+++ b/pkgs/by-name/uf/ufolint/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ufolint
diff --git a/pkgs/by-name/un/unify/package.nix b/pkgs/by-name/un/unify/package.nix
new file mode 100644
index 000000000000..6bcfbbc0fa83
--- /dev/null
+++ b/pkgs/by-name/un/unify/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.unify
diff --git a/pkgs/by-name/un/unrpa/package.nix b/pkgs/by-name/un/unrpa/package.nix
new file mode 100644
index 000000000000..35bef12e1c3b
--- /dev/null
+++ b/pkgs/by-name/un/unrpa/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.unrpa
diff --git a/pkgs/by-name/up/update-dotdee/package.nix b/pkgs/by-name/up/update-dotdee/package.nix
new file mode 100644
index 000000000000..fb1c3f8a993b
--- /dev/null
+++ b/pkgs/by-name/up/update-dotdee/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.update-dotdee
diff --git a/pkgs/by-name/us/usort/package.nix b/pkgs/by-name/us/usort/package.nix
new file mode 100644
index 000000000000..88c68c60767b
--- /dev/null
+++ b/pkgs/by-name/us/usort/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.usort
diff --git a/pkgs/by-name/vd/vdirsyncer/package.nix b/pkgs/by-name/vd/vdirsyncer/package.nix
new file mode 100644
index 000000000000..1068e23f31a2
--- /dev/null
+++ b/pkgs/by-name/vd/vdirsyncer/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.vdirsyncer
diff --git a/pkgs/by-name/vi/virtualenv-clone/package.nix b/pkgs/by-name/vi/virtualenv-clone/package.nix
new file mode 100644
index 000000000000..c05909e30e9e
--- /dev/null
+++ b/pkgs/by-name/vi/virtualenv-clone/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.virtualenv-clone
diff --git a/pkgs/by-name/vi/virtualenv/package.nix b/pkgs/by-name/vi/virtualenv/package.nix
new file mode 100644
index 000000000000..d4f5944454e7
--- /dev/null
+++ b/pkgs/by-name/vi/virtualenv/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.virtualenv
diff --git a/pkgs/by-name/vi/vivisect/package.nix b/pkgs/by-name/vi/vivisect/package.nix
new file mode 100644
index 000000000000..bf27f93d6eae
--- /dev/null
+++ b/pkgs/by-name/vi/vivisect/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.(vivisect.override { withGui = true; })
diff --git a/pkgs/by-name/vn/vncdo/package.nix b/pkgs/by-name/vn/vncdo/package.nix
new file mode 100644
index 000000000000..c7044a7818d7
--- /dev/null
+++ b/pkgs/by-name/vn/vncdo/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.vncdo
diff --git a/pkgs/by-name/vp/vprof/package.nix b/pkgs/by-name/vp/vprof/package.nix
new file mode 100644
index 000000000000..1e8a9bb05d14
--- /dev/null
+++ b/pkgs/by-name/vp/vprof/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.vprof
diff --git a/pkgs/by-name/vy/vyper/package.nix b/pkgs/by-name/vy/vyper/package.nix
new file mode 100644
index 000000000000..933dcf715777
--- /dev/null
+++ b/pkgs/by-name/vy/vyper/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.vyper
diff --git a/pkgs/by-name/we/webssh/package.nix b/pkgs/by-name/we/webssh/package.nix
new file mode 100644
index 000000000000..784613bd1ef8
--- /dev/null
+++ b/pkgs/by-name/we/webssh/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.webssh
diff --git a/pkgs/by-name/wf/wfuzz/package.nix b/pkgs/by-name/wf/wfuzz/package.nix
new file mode 100644
index 000000000000..931f9bdb8470
--- /dev/null
+++ b/pkgs/by-name/wf/wfuzz/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.wfuzz
diff --git a/pkgs/by-name/wh/whispers/package.nix b/pkgs/by-name/wh/whispers/package.nix
new file mode 100644
index 000000000000..ab4122611b97
--- /dev/null
+++ b/pkgs/by-name/wh/whispers/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.whispers
diff --git a/pkgs/by-name/xd/xdot/package.nix b/pkgs/by-name/xd/xdot/package.nix
new file mode 100644
index 000000000000..d15f2ce8c7ec
--- /dev/null
+++ b/pkgs/by-name/xd/xdot/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.xdot
diff --git a/pkgs/by-name/xk/xkcdpass/package.nix b/pkgs/by-name/xk/xkcdpass/package.nix
new file mode 100644
index 000000000000..cbeaa9a11711
--- /dev/null
+++ b/pkgs/by-name/xk/xkcdpass/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.xkcdpass
diff --git a/pkgs/by-name/xl/xlsx2csv/package.nix b/pkgs/by-name/xl/xlsx2csv/package.nix
new file mode 100644
index 000000000000..97d5395aa713
--- /dev/null
+++ b/pkgs/by-name/xl/xlsx2csv/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.xlsx2csv
diff --git a/pkgs/by-name/xm/xml2rfc/package.nix b/pkgs/by-name/xm/xml2rfc/package.nix
new file mode 100644
index 000000000000..57bec93daf5d
--- /dev/null
+++ b/pkgs/by-name/xm/xml2rfc/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.xml2rfc
diff --git a/pkgs/by-name/ya/yamale/package.nix b/pkgs/by-name/ya/yamale/package.nix
new file mode 100644
index 000000000000..100051b847ba
--- /dev/null
+++ b/pkgs/by-name/ya/yamale/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.yamale
diff --git a/pkgs/by-name/ya/yamllint/package.nix b/pkgs/by-name/ya/yamllint/package.nix
new file mode 100644
index 000000000000..24f7444b97ce
--- /dev/null
+++ b/pkgs/by-name/ya/yamllint/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.yamllint
diff --git a/pkgs/by-name/ya/yapf/package.nix b/pkgs/by-name/ya/yapf/package.nix
new file mode 100644
index 000000000000..e21a7e8d538d
--- /dev/null
+++ b/pkgs/by-name/ya/yapf/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.yapf
diff --git a/pkgs/by-name/yd/ydiff/package.nix b/pkgs/by-name/yd/ydiff/package.nix
new file mode 100644
index 000000000000..d118a6e0a4bf
--- /dev/null
+++ b/pkgs/by-name/yd/ydiff/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.ydiff
diff --git a/pkgs/by-name/yo/youtube-dl-light/package.nix b/pkgs/by-name/yo/youtube-dl-light/package.nix
new file mode 100644
index 000000000000..2f6112596802
--- /dev/null
+++ b/pkgs/by-name/yo/youtube-dl-light/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.youtube-dl-light
diff --git a/pkgs/by-name/yo/youtube-dl/package.nix b/pkgs/by-name/yo/youtube-dl/package.nix
new file mode 100644
index 000000000000..3e2a59a6b282
--- /dev/null
+++ b/pkgs/by-name/yo/youtube-dl/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.youtube-dl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c11592b9c0c5..ac57b9bfec6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -273,11 +273,8 @@ with pkgs;
 
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
-  aocd = with python3Packages; toPythonApplication aocd;
 
-  cve = with python3Packages; toPythonApplication cvelib;
 
-  bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
 
   # Zip file format only allows times after year 1980, which makes e.g. Python
   # wheel building fail with:
@@ -329,7 +326,6 @@ with pkgs;
 
   dhallToNix = callPackage ../build-support/dhall/to-nix.nix { };
 
-  dinghy = with python3Packages; toPythonApplication dinghy;
 
   djgpp = djgpp_i586;
   djgpp_i586 = callPackage ../development/compilers/djgpp {
@@ -343,7 +339,6 @@ with pkgs;
     }
   );
 
-  dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
 
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
@@ -351,7 +346,6 @@ with pkgs;
     catch2 = catch2_3;
   };
 
-  enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };
 
   inherit (gridlock) nyarr;
 
@@ -359,7 +353,6 @@ with pkgs;
 
   kdePackages = callPackage ../kde { };
 
-  buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
 
   mumps-mpi = callPackage ../by-name/mu/mumps/package.nix { mpiSupport = true; };
 
@@ -373,7 +366,6 @@ with pkgs;
 
   octodns-providers = octodns.providers;
 
-  oletools = with python3.pkgs; toPythonApplication oletools;
 
   ollama-cpu = callPackage ../by-name/ol/ollama/package.nix { acceleration = false; };
   ollama-rocm = callPackage ../by-name/ol/ollama/package.nix { acceleration = "rocm"; };
@@ -489,7 +481,6 @@ with pkgs;
 
   prefer-remote-fetch = import ../build-support/prefer-remote-fetch;
 
-  magika = with python3Packages; toPythonApplication magika;
 
   mysql-shell = mysql-shell_8;
 
@@ -954,9 +945,7 @@ with pkgs;
 
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  acquire = with python3Packages; toPythonApplication acquire;
 
-  actdiag = with python3.pkgs; toPythonApplication actdiag;
 
   opnplug = adlplug.override { type = "OPN"; };
 
@@ -968,7 +957,6 @@ with pkgs;
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
 
-  aioblescan = with python3Packages; toPythonApplication aioblescan;
 
   inherit (recurseIntoAttrs (callPackage ../tools/package-management/akku { }))
     akku
@@ -983,22 +971,18 @@ with pkgs;
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
-  auditwheel = with python3Packages; toPythonApplication auditwheel;
 
   davinci-resolve-studio = callPackage ../by-name/da/davinci-resolve/package.nix {
     studioVariant = true;
   };
 
-  dehinter = with python3Packages; toPythonApplication dehinter;
 
   gamescope-wsi = callPackage ../by-name/ga/gamescope/package.nix {
     enableExecutable = false;
     enableWsi = true;
   };
 
-  font-v = with python3Packages; toPythonApplication font-v;
 
-  fontbakery = with python3Packages; toPythonApplication fontbakery;
 
   genealogos-api = genealogos-cli.override {
     crate = "api";
@@ -1026,17 +1010,13 @@ with pkgs;
     withUsdView = true;
   };
 
-  py7zr = with python3Packages; toPythonApplication py7zr;
 
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  sdkmanager = with python3Packages; toPythonApplication sdkmanager;
 
-  shaperglot = with python3Packages; toPythonApplication shaperglot;
 
-  ufolint = with python3Packages; toPythonApplication ufolint;
 
   ventoy-full = ventoy.override {
     withCryptsetup = true;
@@ -1053,7 +1033,6 @@ with pkgs;
     defaultGuiType = "qt5";
   };
 
-  vprof = with python3Packages; toPythonApplication vprof;
 
   waydroid-nftables = waydroid.override { withNftables = true; };
 
@@ -1094,13 +1073,10 @@ with pkgs;
     withpcre2 = false;
   };
 
-  bump2version = with python3Packages; toPythonApplication bump2version;
 
   cgit = callPackage ../applications/version-management/cgit { };
 
-  datalad = with python3Packages; toPythonApplication datalad;
 
-  datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
 
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
@@ -1160,11 +1136,8 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
 
-  git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
 
-  git-revise = with python3Packages; toPythonApplication git-revise;
 
   ### APPLICATIONS/EMULATORS
 
@@ -1251,7 +1224,6 @@ with pkgs;
     in
     ppsspp.override argset;
 
-  py65 = with python3.pkgs; toPythonApplication py65;
 
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
     withWayland = true;
@@ -1336,7 +1308,6 @@ with pkgs;
   };
   termite-unwrapped = callPackage ../applications/terminal-emulators/termite { };
 
-  twine = with python3Packages; toPythonApplication twine;
 
   inherit (callPackages ../development/tools/ammonite { })
     ammonite_2_12
@@ -1377,7 +1348,6 @@ with pkgs;
 
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
-  autoflake = with python3.pkgs; toPythonApplication autoflake;
 
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
 
@@ -1428,7 +1398,6 @@ with pkgs;
 
   bitwarden-menu = python3Packages.callPackage ../applications/misc/bitwarden-menu { };
 
-  blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
   bucklespring = bucklespring-x11;
@@ -1444,7 +1413,6 @@ with pkgs;
     buildbot-worker
     ;
 
-  certipy = with python3Packages; toPythonApplication certipy-ad;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
@@ -1452,31 +1420,26 @@ with pkgs;
 
   coolreader = libsForQt5.callPackage ../applications/misc/coolreader { };
 
-  corsair = with python3Packages; toPythonApplication corsair-scan;
 
   inherit (cue) writeCueValidator;
 
   dazel = python3Packages.callPackage ../development/tools/dazel { };
 
-  detect-secrets = with python3Packages; toPythonApplication detect-secrets;
 
   deterministic-host-uname = deterministic-uname.override {
     forPlatform = stdenv.targetPlatform; # offset by 1 so it works in nativeBuildInputs
   };
 
-  dkimpy = with python3Packages; toPythonApplication dkimpy;
 
   esbuild = callPackage ../development/tools/esbuild { };
 
   esbuild_netlify = callPackage ../development/tools/esbuild/netlify.nix { };
 
-  libfx2 = with python3Packages; toPythonApplication fx2;
 
   flirc = libsForQt5.callPackage ../applications/video/flirc {
     readline = readline70;
   };
 
-  foxdot = with python3Packages; toPythonApplication foxdot;
 
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
 
@@ -1486,9 +1449,7 @@ with pkgs;
 
   github-changelog-generator = callPackage ../development/tools/github-changelog-generator { };
 
-  github-to-sqlite = with python3Packages; toPythonApplication github-to-sqlite;
 
-  gistyc = with python3Packages; toPythonApplication gistyc;
 
   glances = python3Packages.callPackage ../applications/system/glances { };
 
@@ -1498,7 +1459,6 @@ with pkgs;
 
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
-  hwi = with python3Packages; toPythonApplication hwi;
 
   pass = callPackage ../tools/security/pass { };
 
@@ -1539,7 +1499,6 @@ with pkgs;
     novacomd = callPackage ../development/mobile/webos/novacomd.nix { };
   };
 
-  apprise = with python3Packages; toPythonApplication apprise;
 
   asmrepl = callPackage ../development/interpreters/asmrepl { };
 
@@ -1555,7 +1514,6 @@ with pkgs;
 
   bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));
 
-  beautysh = with python3.pkgs; toPythonApplication beautysh;
 
   inherit (callPackages ../misc/logging/beats/7.x.nix { })
     auditbeat7
@@ -1571,7 +1529,6 @@ with pkgs;
   metricbeat = metricbeat7;
   packetbeat = packetbeat7;
 
-  biliass = with python3.pkgs; toPythonApplication biliass;
 
   charles = charles5;
   inherit (callPackages ../applications/networking/charles { })
@@ -1586,9 +1543,7 @@ with pkgs;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
 
-  behave = with python3Packages; toPythonApplication behave;
 
-  blockdiag = with python3Packages; toPythonApplication blockdiag;
 
   boomerang = libsForQt5.callPackage ../development/tools/boomerang { };
 
@@ -1631,13 +1586,9 @@ with pkgs;
       ;
   };
 
-  clevercsv = with python3Packages; toPythonApplication clevercsv;
 
-  cleanit = with python3Packages; toPythonApplication cleanit;
 
-  clickgen = with python3Packages; toPythonApplication clickgen;
 
-  coloredlogs = with python3Packages; toPythonApplication coloredlogs;
 
   czkawka-full = czkawka.wrapper.override {
     extraPackages = [ ffmpeg ];
@@ -1671,17 +1622,12 @@ with pkgs;
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
-  cot = with python3Packages; toPythonApplication cot;
 
-  crossplane = with python3Packages; toPythonApplication crossplane;
 
-  csv2md = with python3Packages; toPythonApplication csv2md;
 
   csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
 
-  dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
 
-  datasette = with python3Packages; toPythonApplication datasette;
 
   datovka = libsForQt5.callPackage ../applications/networking/datovka { };
 
@@ -1719,7 +1665,6 @@ with pkgs;
     inherit ocamlPackages;
   };
 
-  dvc = with python3.pkgs; toPythonApplication dvc;
 
   dvc-with-remotes = dvc.override {
     enableGoogle = true;
@@ -1740,7 +1685,6 @@ with pkgs;
 
   easycrypt-runtest = callPackage ../applications/science/logic/easycrypt/runtest.nix { };
 
-  easyocr = with python3.pkgs; toPythonApplication easyocr;
 
   espanso-wayland = espanso.override {
     x11Support = false;
@@ -1755,7 +1699,6 @@ with pkgs;
 
   dblatexFull = dblatex.override { enableAllFeatures = true; };
 
-  latex2mathml = with python3Packages; toPythonApplication latex2mathml;
 
   pgf = pgf2;
 
@@ -1802,7 +1745,6 @@ with pkgs;
     inherit (darwin) libresolv;
   };
 
-  hocr-tools = with python3Packages; toPythonApplication hocr-tools;
 
   hopper = qt5.callPackage ../development/tools/analysis/hopper { };
 
@@ -1816,13 +1758,11 @@ with pkgs;
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
 
-  intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
 
   jellyfin-desktop = kdePackages.callPackage ../applications/video/jellyfin-desktop { };
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
-  klaus = with python3Packages; toPythonApplication klaus;
 
   klipper = callPackage ../servers/klipper { };
 
@@ -1834,7 +1774,6 @@ with pkgs;
 
   klog = qt5.callPackage ../applications/radio/klog { };
 
-  lexicon = with python3Packages; toPythonApplication dns-lexicon;
 
   lgogdownloader-gui = callPackage ../by-name/lg/lgogdownloader/package.nix { enableGui = true; };
 
@@ -1843,13 +1782,11 @@ with pkgs;
     enableDarwinSandbox = false;
   };
 
-  kaggle = with python3Packages; toPythonApplication kaggle;
 
   maliit-framework = libsForQt5.callPackage ../applications/misc/maliit-framework { };
 
   maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
 
-  materialx = with python3Packages; toPythonApplication materialx;
 
   # while building documentation meson may want to run binaries for host
   # which needs an emulator
@@ -1891,35 +1828,26 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  nodepy-runtime = with python3.pkgs; toPythonApplication nodepy-runtime;
 
-  nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
 
-  nsz = with python3.pkgs; toPythonApplication nsz;
 
-  ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
 
   online-judge-template-generator =
     python3Packages.callPackage ../tools/misc/online-judge-template-generator
       { };
 
-  online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
   opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
 
   inherit (ocamlPackages) patdiff;
 
-  patool = with python3Packages; toPythonApplication patool;
 
-  pixcat = with python3Packages; toPythonApplication pixcat;
 
   psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
-  ropgadget = with python3Packages; toPythonApplication ropgadget;
 
-  scour = with python3Packages; toPythonApplication scour;
 
   steampipePackages = recurseIntoAttrs (callPackage ../tools/misc/steampipe-packages { });
 
@@ -1970,7 +1898,6 @@ with pkgs;
     util-linux = util-linuxMinimal;
   };
 
-  apc-temp-fetch = with python3.pkgs; callPackage ../tools/networking/apc-temp-fetch { };
 
   asciidoc-full = asciidoc.override {
     enableStandardFeatures = true;
@@ -2074,7 +2001,6 @@ with pkgs;
 
   collectd-data = callPackage ../tools/system/collectd/data.nix { };
 
-  unify = with python3Packages; toPythonApplication unify;
 
   persistent-evdev = python3Packages.callPackage ../servers/persistent-evdev { };
 
@@ -2148,7 +2074,6 @@ with pkgs;
         { };
   };
 
-  blacken-docs = with python3Packages; toPythonApplication blacken-docs;
 
   bluetooth_battery = python3Packages.callPackage ../applications/misc/bluetooth_battery { };
 
@@ -2291,7 +2216,6 @@ with pkgs;
 
   uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
 
-  xkcdpass = with python3Packages; toPythonApplication xkcdpass;
 
   zonemaster-cli = perlPackages.ZonemasterCLI;
 
@@ -2327,13 +2251,11 @@ with pkgs;
 
   evtest-qt = libsForQt5.callPackage ../applications/misc/evtest-qt { };
 
-  executor = with python3Packages; toPythonApplication executor;
 
   exiftool = perlPackages.ImageExifTool;
 
   expect = tclPackages.expect;
 
-  Fabric = with python3Packages; toPythonApplication fabric;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
@@ -2435,7 +2357,6 @@ with pkgs;
 
   gawkInteractive = gawk.override { interactive = true; };
 
-  gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
 
   gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
     gitlabEnterprise = true;
@@ -2538,17 +2459,14 @@ with pkgs;
     with-gce = true;
   };
 
-  google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
 
   gparted-full = gparted.override { withAllTools = true; };
 
-  gdown = with python3Packages; toPythonApplication gdown;
 
   gpt4all-cuda = gpt4all.override {
     cudaSupport = true;
   };
 
-  gprof2dot = with python3Packages; toPythonApplication gprof2dot;
 
   grails = callPackage ../development/web/grails { jdk = null; };
 
@@ -2601,13 +2519,10 @@ with pkgs;
     stdenv = stdenv_32bit;
   };
 
-  gruut = with python3.pkgs; toPythonApplication gruut;
 
-  gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
 
   gup = callPackage ../development/tools/build-managers/gup { };
 
-  gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
 
   gzip = callPackage ../tools/compression/gzip { };
 
@@ -2615,7 +2530,6 @@ with pkgs;
     callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix
       { };
 
-  hassil = with python3Packages; toPythonApplication hassil;
 
   haste-client = callPackage ../tools/misc/haste-client { };
 
@@ -2656,15 +2570,12 @@ with pkgs;
 
   hotdoc = python3Packages.callPackage ../development/tools/hotdoc { };
 
-  hpccm = with python3Packages; toPythonApplication hpccm;
 
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
-  httpie = with python3Packages; toPythonApplication httpie;
 
   hue-plus = libsForQt5.callPackage ../applications/misc/hue-plus { };
 
-  humanfriendly = with python3Packages; toPythonApplication humanfriendly;
 
   hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
 
@@ -2691,23 +2602,18 @@ with pkgs;
 
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
-  indexed-bzip2 = with python3Packages; toPythonApplication indexed-bzip2;
 
   infisical = callPackage ../development/tools/infisical { };
 
   input-remapper = python3Packages.callPackage ../tools/inputmethods/input-remapper { };
 
-  internetarchive = with python3Packages; toPythonApplication internetarchive;
 
-  iocextract = with python3Packages; toPythonApplication iocextract;
 
-  iocsearcher = with python3Packages; toPythonApplication iocsearcher;
 
   iperf2 = callPackage ../tools/networking/iperf/2.nix { };
   iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
-  i-pi = with python3Packages; toPythonApplication i-pi;
 
   # ipscan is commonly known under the name angryipscanner
   angryipscanner = ipscan;
@@ -2732,19 +2638,14 @@ with pkgs;
     usePulseaudio = true;
   };
 
-  jc = with python3Packages; toPythonApplication jc;
 
-  jello = with python3Packages; toPythonApplication jello;
 
   jl = haskellPackages.jl;
 
   jkqtplotter = libsForQt5.callPackage ../development/libraries/jkqtplotter { };
 
-  jpylyzer = with python3Packages; toPythonApplication jpylyzer;
 
-  jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
 
-  json-schema-for-humans = with python3Packages; toPythonApplication json-schema-for-humans;
 
   jupyter = callPackage ../applications/editors/jupyter { };
 
@@ -2773,7 +2674,6 @@ with pkgs;
 
   kaffeine = libsForQt5.callPackage ../applications/video/kaffeine { };
 
-  keepkey-agent = with python3Packages; toPythonApplication keepkey-agent;
 
   keybase = callPackage ../tools/security/keybase { };
 
@@ -2822,15 +2722,11 @@ with pkgs;
 
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
-  maubot = with python3Packages; toPythonApplication maubot;
 
   mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
 
-  m2r = with python3Packages; toPythonApplication m2r;
 
-  md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
-  md2pdf = with python3Packages; toPythonApplication md2pdf;
 
   mdcat = callPackage ../tools/text/mdcat {
     inherit (python3Packages) ansi2html;
@@ -2842,7 +2738,6 @@ with pkgs;
 
   mhonarc = perlPackages.MHonArc;
 
-  nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
   netdata = callPackage ../tools/system/netdata {
     protobuf = protobuf_21;
@@ -2904,9 +2799,7 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
-  ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;
 
-  leanblueprint = with python3Packages; toPythonApplication leanblueprint;
 
   inherit (callPackage ../development/tools/lerna { })
     lerna_6
@@ -2989,7 +2882,6 @@ with pkgs;
 
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
 
-  liquidctl = with python3Packages; toPythonApplication liquidctl;
 
   xz = callPackage ../tools/compression/xz { };
 
@@ -3002,11 +2894,9 @@ with pkgs;
     mangohud32 = pkgsi686Linux.mangohud;
   };
 
-  marimo = with python3Packages; toPythonApplication marimo;
 
   mbutil = python310Packages.callPackage ../applications/misc/mbutil { };
 
-  mcstatus = with python3Packages; toPythonApplication mcstatus;
 
   miniupnpd = callPackage ../tools/networking/miniupnpd { };
 
@@ -3018,7 +2908,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  mitmproxy = with python3Packages; toPythonApplication mitmproxy;
 
   mjpegtoolsFull = mjpegtools.override {
     withMinimal = false;
@@ -3026,7 +2915,6 @@ with pkgs;
 
   mkpasswd = hiPrio (callPackage ../tools/security/mkpasswd { });
 
-  molecule = with python3Packages; toPythonApplication molecule;
 
   moreutils = callPackage ../tools/misc/moreutils {
     docbook-xsl = docbook_xsl;
@@ -3100,7 +2988,6 @@ with pkgs;
     nomad_1_11
     ;
 
-  nth = with python3Packages; toPythonApplication name-that-hash;
 
   nvchecker =
     with python3Packages;
@@ -3152,7 +3039,6 @@ with pkgs;
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
   };
 
-  nwdiag = with python3Packages; toPythonApplication nwdiag;
 
   ofono-phonesim = libsForQt5.callPackage ../development/tools/ofono-phonesim { };
 
@@ -3160,11 +3046,9 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  ome_zarr = with python3Packages; toPythonApplication ome-zarr;
 
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
-  open-interpreter = with python3Packages; toPythonApplication open-interpreter;
 
   openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
 
@@ -3221,7 +3105,6 @@ with pkgs;
 
   namespaced-openvpn = python3Packages.callPackage ../tools/networking/namespaced-openvpn { };
 
-  update-dotdee = with python3Packages; toPythonApplication update-dotdee;
 
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
 
@@ -3280,7 +3163,6 @@ with pkgs;
 
   pulumiPackages = recurseIntoAttrs pulumi.pkgs;
 
-  py3dtiles = with python3Packages; toPythonApplication py3dtiles;
 
   patch = gnupatch;
 
@@ -3291,7 +3173,6 @@ with pkgs;
 
   pdd = python3Packages.callPackage ../tools/misc/pdd { };
 
-  pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
   pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
 
@@ -3336,7 +3217,6 @@ with pkgs;
 
   plexRaw = callPackage ../servers/plex/raw.nix { };
 
-  tabview = with python3Packages; toPythonApplication tabview;
 
   tautulli = python3Packages.callPackage ../servers/tautulli { };
 
@@ -3360,21 +3240,13 @@ with pkgs;
 
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix { };
 
-  pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
 
-  pyinfra = with python3Packages; toPythonApplication pyinfra;
 
-  pylint = with python3Packages; toPythonApplication pylint;
 
-  pyocd = with python3Packages; toPythonApplication pyocd;
 
-  pypass = with python3Packages; toPythonApplication pypass;
 
-  pydeps = with python3Packages; toPythonApplication pydeps;
 
-  pywal = with python3Packages; toPythonApplication pywal;
 
-  remarshal = with python3Packages; toPythonApplication remarshal;
 
   riseup-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
     provider = "riseup";
@@ -3401,20 +3273,15 @@ with pkgs;
 
   radeon-profile = libsForQt5.callPackage ../tools/misc/radeon-profile { };
 
-  rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
 
-  rapidgzip = with python3Packages; toPythonApplication rapidgzip;
 
-  ratarmount = with python3Packages; toPythonApplication ratarmount;
 
   inherit (callPackage ../tools/security/rekor { })
     rekor-cli
     rekor-server
     ;
 
-  rst2pdf = with python3Packages; toPythonApplication rst2pdf;
 
-  rstcheck = with python3Packages; toPythonApplication rstcheck;
 
   rstcheckWithSphinx = rstcheck.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.sphinx;
@@ -3433,7 +3300,6 @@ with pkgs;
 
   remote-exec = python3Packages.callPackage ../tools/misc/remote-exec { };
 
-  reptor = with python3.pkgs; toPythonApplication reptor;
 
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
@@ -3441,7 +3307,6 @@ with pkgs;
     resholve
     ;
 
-  reuse = with python3.pkgs; toPythonApplication reuse;
 
   rmate = rubyPackages.rmate;
 
@@ -3461,9 +3326,7 @@ with pkgs;
 
   s3cmd = python3Packages.callPackage ../tools/networking/s3cmd { };
 
-  s3-credentials = with python3Packages; toPythonApplication s3-credentials;
 
-  safety-cli = with python3.pkgs; toPythonApplication safety;
 
   sasview = callPackage ../applications/science/misc/sasview { };
 
@@ -3472,13 +3335,10 @@ with pkgs;
   semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
   inherit (semgrep.passthru) semgrep-core;
 
-  seqdiag = with python3Packages; toPythonApplication seqdiag;
 
   shellify = haskellPackages.shellify.bin;
 
-  shiv = with python3Packages; toPythonApplication shiv;
 
-  slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
 
   # aka., pgp-tools
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
@@ -3503,9 +3363,7 @@ with pkgs;
 
   spoof-mac = python3Packages.callPackage ../tools/networking/spoof-mac { };
 
-  stm32loader = with python3Packages; toPythonApplication stm32loader;
 
-  solc-select = with python3Packages; toPythonApplication solc-select;
 
   splot = haskell.lib.compose.justStaticExecutables haskellPackages.splot;
 
@@ -3528,7 +3386,6 @@ with pkgs;
     openssl = openssl.override { withZlib = true; };
   };
 
-  staticjinja = with python3.pkgs; toPythonApplication staticjinja;
 
   stoken = callPackage ../tools/security/stoken (config.stoken or { });
 
@@ -3542,7 +3399,6 @@ with pkgs;
 
   su = shadow.su;
 
-  subzerod = with python3Packages; toPythonApplication subzerod;
 
   system-config-printer = callPackage ../tools/misc/system-config-printer {
     libxml2 = libxml2Python;
@@ -3590,19 +3446,14 @@ with pkgs;
 
   trackma-qt = trackma.override { withQT = true; };
 
-  trezorctl = with python3Packages; toPythonApplication trezor;
 
-  trezor-agent = with python3Packages; toPythonApplication trezor-agent;
 
-  ttp = with python3.pkgs; toPythonApplication ttp;
 
   trace-cmd = callPackage ../os-specific/linux/trace-cmd { };
 
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
-  translatepy = with python3.pkgs; toPythonApplication translatepy;
 
-  trytond = with python3Packages; toPythonApplication trytond;
 
   ttfautohint-nox = ttfautohint.override { enableGUI = false; };
 
@@ -3617,9 +3468,7 @@ with pkgs;
     withPython = true;
   };
 
-  unrpa = with python3Packages; toPythonApplication unrpa;
 
-  usort = with python3Packages; toPythonApplication usort;
 
   vacuum = libsForQt5.callPackage ../applications/networking/instant-messengers/vacuum { };
 
@@ -3702,7 +3551,6 @@ with pkgs;
   varnishPackages = varnish77Packages;
   varnish = varnishPackages.varnish;
 
-  vncdo = with python3Packages; toPythonApplication vncdo;
 
   # An alias to work around the splicing incidents
   # Related:
@@ -3723,7 +3571,6 @@ with pkgs;
 
   xdeltaUnstable = callPackage ../tools/compression/xdelta/unstable.nix { };
 
-  xdot = with python3Packages; toPythonApplication xdot;
 
   libxfs = xfsprogs.dev;
 
@@ -3733,7 +3580,6 @@ with pkgs;
     inherit (texFunctions) fontsConf;
   };
 
-  yapf = with python3Packages; toPythonApplication yapf;
 
   yarn-berry_4 = yarn-berry.override { berryVersion = 4; };
   yarn-berry_4-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
@@ -3753,7 +3599,6 @@ with pkgs;
     fixup_yarn_lock
     ;
 
-  yamllint = with python3Packages; toPythonApplication yamllint;
 
   # To expose more packages for Yi, override the extraPackages arg.
   yi = callPackage ../applications/editors/yi/wrapper.nix { };
@@ -3792,7 +3637,6 @@ with pkgs;
 
   fishPlugins = recurseIntoAttrs (callPackage ../shells/fish/plugins { });
 
-  powerline = with python3Packages; toPythonApplication powerline;
 
   ### DEVELOPMENT / COMPILERS
   temurin-bin-25 = javaPackages.compiler.temurin-bin.jdk-25;
@@ -3921,7 +3765,6 @@ with pkgs;
     else
       callPackage ../development/compilers/fbc { };
 
-  filecheck = with python3Packages; toPythonApplication filecheck;
 
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
   flutterPackages-source = recurseIntoAttrs (
@@ -4867,7 +4710,6 @@ with pkgs;
     vala
     ;
 
-  vyper = with python3Packages; toPythonApplication vyper;
 
   wrapCCWith =
     {
@@ -5338,11 +5180,9 @@ with pkgs;
 
   pythonDocs = recurseIntoAttrs (callPackage ../development/interpreters/python/cpython/docs { });
 
-  svg2tikz = with python3.pkgs; toPythonApplication svg2tikz;
 
   poetryPlugins = recurseIntoAttrs poetry.plugins;
 
-  pipx = with python3.pkgs; toPythonApplication pipx;
 
   pipewire = callPackage ../development/libraries/pipewire {
     # ffmpeg depends on SDL2 which depends on pipewire by default.
@@ -5489,11 +5329,9 @@ with pkgs;
     alloy
     ;
 
-  anybadge = with python3Packages; toPythonApplication anybadge;
 
   ansible = python3Packages.toPythonApplication python3Packages.ansible-core;
 
-  ansible-builder = with python3Packages; toPythonApplication ansible-builder;
 
   yakut = python3Packages.callPackage ../development/tools/misc/yakut { };
 
@@ -5530,7 +5368,6 @@ with pkgs;
 
   libastyle = astyle.override { asLibrary = true; };
 
-  aws-adfs = with python3Packages; toPythonApplication aws-adfs;
 
   electron-source = callPackage ../development/tools/electron { };
 
@@ -5599,7 +5436,6 @@ with pkgs;
 
   automake118x = callPackage ../development/tools/misc/automake/automake-1.18.x.nix { };
 
-  bandit = with python3Packages; toPythonApplication bandit;
 
   bazel = bazel_7;
 
@@ -5693,9 +5529,7 @@ with pkgs;
     wrapGas = true;
   };
 
-  black = with python3Packages; toPythonApplication black;
 
-  black-macchiato = with python3Packages; toPythonApplication black-macchiato;
 
   buildkite-test-collector-rust =
     callPackage ../development/tools/continuous-integration/buildkite-test-collector-rust
@@ -5705,7 +5539,6 @@ with pkgs;
   libbpf = callPackage ../os-specific/linux/libbpf { };
   libbpf_0 = callPackage ../os-specific/linux/libbpf/0.x.nix { };
 
-  bundlewrap = with python3.pkgs; toPythonApplication bundlewrap;
 
   # Wrapper that works as gcc or g++
   # It can be used by setting in nixpkgs config like this, for example:
@@ -5768,7 +5601,6 @@ with pkgs;
 
   chruby = callPackage ../development/tools/misc/chruby { rubies = null; };
 
-  cookiecutter = with python3Packages; toPythonApplication cookiecutter;
 
   ctags = callPackage ../development/tools/misc/ctags { };
 
@@ -5797,13 +5629,11 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  credstash = with python3Packages; toPythonApplication credstash;
 
   creduce = callPackage ../development/tools/misc/creduce {
     inherit (llvmPackages_18) llvm libclang;
   };
 
-  css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
 
   cvise = python3Packages.callPackage ../development/tools/misc/cvise {
     # cvise needs a port to latest llvm-21:
@@ -5816,7 +5646,6 @@ with pkgs;
     includeUnfree = true;
   };
 
-  dbt = with python3Packages; toPythonApplication dbt-core;
 
   libcxx = llvmPackages.libcxx;
 
@@ -5867,11 +5696,8 @@ with pkgs;
         binutils = binutils;
       };
 
-  docutils = with python3Packages; toPythonApplication docutils;
 
-  doit = with python3Packages; toPythonApplication doit;
 
-  dot2tex = with python3.pkgs; toPythonApplication dot2tex;
 
   doxygen_gui = lowPrio (doxygen.override { withGui = true; });
 
@@ -5909,7 +5735,6 @@ with pkgs;
   gradle_9 = gradle-packages.gradle_9.wrapped;
   gradle = gradle-packages.gradle.wrapped;
 
-  griffe = with python3Packages; toPythonApplication griffe;
 
   hadolint =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
@@ -5934,7 +5759,6 @@ with pkgs;
     inochi-session
     ;
 
-  jenkins-job-builder = with python3Packages; toPythonApplication jenkins-job-builder;
 
   kustomize = callPackage ../development/tools/kustomize { };
 
@@ -5954,7 +5778,6 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
-  lit = with python3Packages; toPythonApplication lit;
 
   massif-visualizer = libsForQt5.callPackage ../development/tools/analysis/massif-visualizer { };
 
@@ -5973,7 +5796,6 @@ with pkgs;
 
   minizinc = callPackage ../development/tools/minizinc { };
 
-  mkdocs = with python3Packages; toPythonApplication mkdocs;
 
   mold = wrapBintoolsWith {
     bintools = mold-unwrapped;
@@ -6012,9 +5834,7 @@ with pkgs;
 
   obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
 
-  openai = with python3Packages; toPythonApplication openai;
 
-  openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
 
   openocd-rp2040 = openocd.overrideAttrs (old: {
     pname = "openocd-rp2040";
@@ -6069,7 +5889,6 @@ with pkgs;
 
   portableService = callPackage ../build-support/portable-service { };
 
-  pyprof2calltree = with python3Packages; toPythonApplication pyprof2calltree;
 
   premake4 = callPackage ../development/tools/misc/premake { };
 
@@ -6077,9 +5896,7 @@ with pkgs;
 
   premake = premake4;
 
-  pycobertura = with python3Packages; toPythonApplication pycobertura;
 
-  pycritty = with python3Packages; toPythonApplication pycritty;
 
   qxmledit = libsForQt5.callPackage ../applications/editors/qxmledit { };
 
@@ -6113,7 +5930,6 @@ with pkgs;
     replay-node-cli
     ;
 
-  rnginline = with python3Packages; toPythonApplication rnginline;
 
   rr = callPackage ../development/tools/analysis/rr { };
 
@@ -6149,7 +5965,6 @@ with pkgs;
   # pandoc takes long to build and documentation isn't needed for just running the cli
   shellcheck-minimal = haskell.lib.compose.justStaticExecutables shellcheck.unwrapped;
 
-  speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
 
   splint = callPackage ../development/tools/analysis/splint {
     flex = flex_2_5_35;
@@ -6164,9 +5979,7 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  sqlite-utils = with python3Packages; toPythonApplication sqlite-utils;
 
-  sqlmap = with python3Packages; toPythonApplication sqlmap;
 
   c0 = callPackage ../development/compilers/c0 {
     stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
@@ -6242,11 +6055,8 @@ with pkgs;
 
   yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
 
-  mypy = with python3Packages; toPythonApplication mypy;
 
-  mypy-protobuf = with python3Packages; toPythonApplication mypy-protobuf;
 
-  basedmypy = with python3Packages; toPythonApplication basedmypy;
 
   ### DEVELOPMENT / LIBRARIES
 
@@ -6260,11 +6070,9 @@ with pkgs;
   allegro4 = callPackage ../development/libraries/allegro { };
   allegro5 = callPackage ../development/libraries/allegro/5.nix { };
 
-  ansi2html = with python3.pkgs; toPythonApplication ansi2html;
 
   appstream = callPackage ../development/libraries/appstream { };
 
-  argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;
 
   asio_1_32_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.32.0"; };
   asio_1_36_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.36.0"; };
@@ -6498,7 +6306,6 @@ with pkgs;
     useMinimalFeatures = true;
   };
 
-  ghp-import = with python3Packages; toPythonApplication ghp-import;
 
   ghcid = haskellPackages.ghcid.bin;
   glfw = glfw3;
@@ -6766,7 +6573,6 @@ with pkgs;
 
   icu = icu76;
 
-  idasen = with python3Packages; toPythonApplication idasen;
 
   imlib2Full = imlib2.override {
     # Compilation error on Darwin with librsvg. For more information see:
@@ -6898,7 +6704,6 @@ with pkgs;
     inherit (lomiri) cmake-extras;
   };
 
-  libretranslate = with python3.pkgs; toPythonApplication libretranslate;
 
   librsb = callPackage ../development/libraries/librsb {
     # Taken from https://build.opensuse.org/package/view_file/science/librsb/librsb.spec
@@ -7196,7 +7001,6 @@ with pkgs;
 
   mpeg2dec = libmpeg2;
 
-  msoffcrypto-tool = with python3.pkgs; toPythonApplication msoffcrypto-tool;
 
   mpich = callPackage ../development/libraries/mpich {
     automake = automake116x;
@@ -7208,7 +7012,6 @@ with pkgs;
     withPm = [ ];
   };
 
-  mygpoclient = with python3.pkgs; toPythonApplication mygpoclient;
 
   nanovna-saver = libsForQt5.callPackage ../applications/science/electronics/nanovna-saver { };
 
@@ -7536,7 +7339,6 @@ with pkgs;
 
   readline = callPackage ../development/libraries/readline/8.3.nix { };
 
-  readmdict = with python3Packages; toPythonApplication readmdict;
 
   kissfftFloat = kissfft.override {
     datatype = "float";
@@ -7625,7 +7427,6 @@ with pkgs;
 
   sigdigger = libsForQt5.callPackage ../applications/radio/sigdigger { };
 
-  sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
 
   graphite2 = callPackage ../development/libraries/silgraphite/graphite2.nix { };
 
@@ -7709,11 +7510,8 @@ with pkgs;
     fftw = fftwFloat;
   };
 
-  sphinx = with python3Packages; toPythonApplication sphinx;
 
-  sphinx-autobuild = with python3Packages; toPythonApplication sphinx-autobuild;
 
-  sphinx-serve = with python3Packages; toPythonApplication sphinx-serve;
 
   inherit (python3Packages) sphinxHook;
 
@@ -8272,7 +8070,6 @@ with pkgs;
   dnsutils = bind.dnsutils;
   dig = lib.addMetaAttrs { mainProgram = "dig"; } bind.dnsutils;
 
-  clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
 
   couchdb3 = callPackage ../servers/http/couchdb/3.nix {
     erlang = beamMinimalPackages.erlang;
@@ -8289,7 +8086,6 @@ with pkgs;
 
   dictDBCollector = callPackage ../servers/dict/dictd-db-collector.nix { };
 
-  dodgy = with python3Packages; toPythonApplication dodgy;
 
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
@@ -8744,7 +8540,6 @@ with pkgs;
 
   public-inbox = perlPackages.callPackage ../servers/mail/public-inbox { };
 
-  pypiserver = with python3Packages; toPythonApplication pypiserver;
 
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
@@ -8771,7 +8566,6 @@ with pkgs;
 
   sambaFull = samba4Full;
 
-  scalene = with python3Packages; toPythonApplication scalene;
 
   shairplay = callPackage ../servers/shairplay { avahi = avahi-compat; };
 
@@ -8807,9 +8601,7 @@ with pkgs;
 
   tomcat = tomcat11;
 
-  virtualenv = with python3Packages; toPythonApplication virtualenv;
 
-  virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
   mkfontdir = mkfontscale;
   xcbproto = xcb-proto;
@@ -9508,7 +9300,6 @@ with pkgs;
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
 
-  papis = with python3Packages; toPythonApplication papis;
 
   scheherazade-new = scheherazade.override {
     version = "4.400";
@@ -9552,7 +9343,6 @@ with pkgs;
   xkeyboard_config = xkeyboard-config;
   xkeyboard-config_custom = callPackage ../by-name/xk/xkeyboard-config/custom.nix { };
 
-  xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
 
   ### APPLICATIONS / GIS
 
@@ -9607,7 +9397,6 @@ with pkgs;
   apngasm = callPackage ../applications/graphics/apngasm { };
   apngasm_2 = callPackage ../applications/graphics/apngasm/2.nix { };
 
-  arelle = with python3Packages; toPythonApplication arelle;
 
   astroid = callPackage ../applications/networking/mailreaders/astroid {
     vim = vim-full.override { features = "normal"; };
@@ -9661,7 +9450,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  breezy = with python3Packages; toPythonApplication breezy;
 
   # calico-felix and calico-node have not been packaged due to libbpf, linking issues
   inherit (callPackage ../applications/networking/cluster/calico { })
@@ -9681,7 +9469,6 @@ with pkgs;
 
   cdparanoia = cdparanoiaIII;
 
-  cdxj-indexer = with python3Packages; toPythonApplication cdxj-indexer;
 
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
@@ -10071,7 +9858,6 @@ with pkgs;
 
   guvcview = libsForQt5.callPackage ../os-specific/linux/guvcview { };
 
-  hachoir = with python3Packages; toPythonApplication hachoir;
 
   heimer = libsForQt5.callPackage ../applications/misc/heimer { };
 
@@ -10096,7 +9882,6 @@ with pkgs;
         haskell.lib.compose.justStaticExecutables
     )
       haskellPackages.hledger-web;
-  hledger-utils = with python3.pkgs; toPythonApplication hledger-utils;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
@@ -10104,7 +9889,6 @@ with pkgs;
 
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
-  hyperglot = with python3Packages; toPythonApplication hyperglot;
 
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
@@ -10112,7 +9896,6 @@ with pkgs;
 
   pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
 
-  pinboard = with python3Packages; toPythonApplication pinboard;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
@@ -10275,7 +10058,6 @@ with pkgs;
     }
   );
 
-  img2pdf = with python3Packages; toPythonApplication img2pdf;
 
   inkscape = callPackage ../applications/graphics/inkscape {
     lcms = lcms2;
@@ -10453,14 +10235,12 @@ with pkgs;
     openexr = openexr_2;
   };
 
-  luddite = with python3Packages; toPythonApplication luddite;
 
   lxi-tools = callPackage ../tools/networking/lxi-tools { };
   lxi-tools-gui = callPackage ../tools/networking/lxi-tools { withGui = true; };
 
   lyx = libsForQt5.callPackage ../applications/misc/lyx { };
 
-  magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
 
   magnetophonDSP = recurseIntoAttrs {
     CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
@@ -10599,7 +10379,6 @@ with pkgs;
 
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
-  pijuice = with python3Packages; toPythonApplication pijuice;
 
   pinegrow6 = callPackage ../applications/editors/pinegrow { pinegrowVersion = "6"; };
 
@@ -10609,7 +10388,6 @@ with pkgs;
 
   pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
 
-  pnglatex = with python3Packages; toPythonApplication pnglatex;
 
   polybarFull = polybar.override {
     alsaSupport = true;
@@ -10638,7 +10416,6 @@ with pkgs;
     softmaker-office-nx
     ;
 
-  taxi-cli = with python3Packages; toPythonApplication taxi;
 
   imapfilter = callPackage ../applications/networking/mailreaders/imapfilter.nix {
     lua = lua5;
@@ -10976,11 +10753,9 @@ with pkgs;
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
 
-  maestral = with python3Packages; toPythonApplication maestral;
 
   maestral-gui = qt6Packages.callPackage ../applications/networking/maestral-qt { };
 
-  myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
 
   lightdm_qt = lightdm.override { withQt5 = true; };
 
@@ -11008,7 +10783,6 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  socialscan = with python3.pkgs; toPythonApplication socialscan;
 
   squeezelite-pulse = callPackage ../by-name/sq/squeezelite/package.nix {
     audioBackend = "pulse";
@@ -11099,7 +10873,6 @@ with pkgs;
 
   termdown = python3Packages.callPackage ../applications/misc/termdown { };
 
-  terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
 
   inherit
     (callPackage ../applications/graphics/tesseract {
@@ -11206,7 +10979,6 @@ with pkgs;
 
   typstPackages = recurseIntoAttrs typst.packages;
 
-  ueberzug = with python3Packages; toPythonApplication ueberzug;
 
   uefitoolPackages = recurseIntoAttrs (callPackage ../tools/system/uefitool/variants.nix { });
   uefitool = uefitoolPackages.new-engine;
@@ -11228,7 +11000,6 @@ with pkgs;
 
   valentina = libsForQt5.callPackage ../applications/misc/valentina { };
 
-  vdirsyncer = with python3Packages; toPythonApplication vdirsyncer;
 
   vim = vimUtils.makeCustomizable (
     callPackage ../applications/editors/vim {
@@ -11360,7 +11131,6 @@ with pkgs;
   kiro-fhs = kiro.fhs;
   kiro-fhsWithPackages = kiro.fhsWithPackages;
 
-  whispers = with python3Packages; toPythonApplication whispers;
 
   # Should always be the version with the most features
   w3m-full = w3m;
@@ -11400,7 +11170,6 @@ with pkgs;
 
   webcamoid = qt6Packages.callPackage ../applications/video/webcamoid { };
 
-  webssh = with python3Packages; toPythonApplication webssh;
 
   wrapWeechat = callPackage ../applications/networking/irc/weechat/wrapper.nix { };
 
@@ -11506,15 +11275,12 @@ with pkgs;
 
   xygrib = libsForQt5.callPackage ../applications/misc/xygrib { };
 
-  ydiff = with python3.pkgs; toPythonApplication ydiff;
 
   yokadi = python3Packages.callPackage ../applications/misc/yokadi { };
 
   your-editor = callPackage ../applications/editors/your-editor { stdenv = gccStdenv; };
 
-  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
 
-  youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
 
   yt-dlp-light = yt-dlp.override {
     atomicparsleySupport = false;
@@ -11601,13 +11367,11 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  ledger-agent = with python3Packages; toPythonApplication ledger-agent;
 
   napari = with python312Packages; toPythonApplication napari;
 
   nano-wallet = libsForQt5.callPackage ../applications/blockchains/nano-wallet { };
 
-  pycoin = with python3Packages; toPythonApplication pycoin;
 
   inherit (callPackages ../applications/blockchains/teos { })
     teos
@@ -11625,17 +11389,12 @@ with pkgs;
     stdenv = llvmPackages.stdenv;
   };
 
-  beancount = with python3.pkgs; toPythonApplication beancount;
 
-  beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
 
-  beancount-black = with python3.pkgs; toPythonApplication beancount-black;
 
-  beanhub-cli = with python3.pkgs; toPythonApplication beanhub-cli;
 
   bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
 
-  beanquery = with python3.pkgs; toPythonApplication beanquery;
 
   bench =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
@@ -11867,7 +11626,6 @@ with pkgs;
   steam-run = steam.run;
   steam-run-free = steam.run-free;
 
-  protonup-ng = with python3Packages; toPythonApplication protonup-ng;
 
   teeworlds-server = teeworlds.override { buildClient = false; };
 
@@ -12039,7 +11797,6 @@ with pkgs;
 
   libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
 
-  molbar = with python3Packages; toPythonApplication molbar;
 
   nwchem = callPackage ../applications/science/chemistry/nwchem {
     blas = blas-ilp64;
@@ -12049,7 +11806,6 @@ with pkgs;
 
   autodock-vina = callPackage ../applications/science/chemistry/autodock-vina { };
 
-  pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
 
   quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso {
     hdf5 = hdf5-fortran;
@@ -12063,9 +11819,7 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  deepdiff = with python3Packages; toPythonApplication deepdiff;
 
-  deep-translator = with python3Packages; toPythonApplication deep-translator;
 
   hh-suite = callPackage ../applications/science/biology/hh-suite {
     inherit (llvmPackages) openmp;
@@ -12088,7 +11842,6 @@ with pkgs;
 
   ### SCIENCE/MACHINE LEARNING
 
-  streamlit = with python3Packages; toPythonApplication streamlit;
 
   ### SCIENCE/MATH
 
@@ -12100,7 +11853,6 @@ with pkgs;
 
   liblapack = lapack-reference;
 
-  notus-scanner = with python3Packages; toPythonApplication notus-scanner;
 
   openblas = callPackage ../development/libraries/science/math/openblas {
     inherit (llvmPackages) openmp;
@@ -12458,7 +12210,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
 
-  spyder = with python3.pkgs; toPythonApplication spyder;
 
   tulip = libsForQt5.callPackage ../applications/science/misc/tulip {
     python3 = python312; # fails to build otherwise
@@ -12532,7 +12283,6 @@ with pkgs;
 
   hplipWithPlugin = hplip.override { withPlugin = true; };
 
-  hjson = with python3Packages; toPythonApplication hjson;
 
   libjack2 = jack2.override { prefix = "lib"; };
 
@@ -12540,7 +12290,6 @@ with pkgs;
 
   j2cli = with python311Packages; toPythonApplication j2cli;
 
-  j2lint = with python3Packages; toPythonApplication j2lint;
 
   kmonad = haskellPackages.kmonad.bin;
 
@@ -12721,7 +12470,6 @@ with pkgs;
   nix-info = callPackage ../tools/nix/info { };
   nix-info-tested = nix-info.override { doCheck = true; };
 
-  nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
 
   inherit (callPackages ../tools/package-management/nix-prefetch-scripts { })
     nix-prefetch-bzr
@@ -12758,11 +12506,8 @@ with pkgs;
 
   pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
 
-  philipstv = with python3Packages; toPythonApplication philipstv;
 
-  pyupgrade = with python3Packages; toPythonApplication pyupgrade;
 
-  pwntools = with python3Packages; toPythonApplication pwntools;
 
   putty = callPackage ../applications/networking/remote/putty {
     gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
@@ -12801,7 +12546,6 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  snscrape = with python3Packages; toPythonApplication snscrape;
 
   sourceAndTags = callPackage ../misc/source-and-tags {
     hasktags = haskellPackages.hasktags;
@@ -12836,9 +12580,7 @@ with pkgs;
 
   vimb = wrapFirefox vimb-unwrapped { };
 
-  vivisect = with python3Packages; toPythonApplication (vivisect.override { withGui = true; });
 
-  py-wacz = with python3Packages; toPythonApplication wacz;
 
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
@@ -12903,7 +12645,6 @@ with pkgs;
     }
   );
 
-  yamale = with python3Packages; toPythonApplication yamale;
 
   zap-chip-gui = zap-chip.override { withGui = true; };
 
@@ -12938,7 +12679,6 @@ with pkgs;
 
   nitrokey-app2 = python3Packages.callPackage ../tools/security/nitrokey-app2 { };
 
-  hy = with python3Packages; toPythonApplication hy;
 
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { };
 
@@ -12965,9 +12705,7 @@ with pkgs;
 
   compressDrvWeb = callPackage ../build-support/compress-drv/web.nix { };
 
-  diceware = with python3Packages; toPythonApplication diceware;
 
-  xml2rfc = with python3Packages; toPythonApplication xml2rfc;
 
   ape = callPackage ../applications/misc/ape { };
   attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
@@ -13014,9 +12752,7 @@ with pkgs;
     nanoizeNewlib = true;
   };
 
-  wfuzz = with python3Packages; toPythonApplication wfuzz;
 
-  sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
