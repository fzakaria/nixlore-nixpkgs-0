From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] various: remove duplicated `v` prefix in changelog url
Date: Thu, 23 Apr 2026 09:12:25 +0000
Message-ID: <512551.c4303175472@nixpkgs.nixlore.dev>
In-Reply-To: <512551@nixpkgs.nixlore.dev>
References: <512551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512551#issuecomment-4303175472
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Here is the command i used to generate the `json` file:
```
nix eval --impure  --json --expr '(import ./gh.nix) { pkgs = import ./. {}; }' -vv | tee found.json
```
   `found.json`
[
      {
        "changelog": "https://github.com/manawenuz/btest-rs/releases/tag/vv0.6.2",
        "name": "btest",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/bt/btest/package.nix:45"
      },
      {
        "changelog": "https://github.com/dnsight/dnsight/releases/tag/vv1.0.2",
        "name": "dnsight",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/dnsight/default.nix:86"
      },
      {
        "changelog": "https://github.com/jfmengels/node-elm-review/blob/vv2.13.4/CHANGELOG.md",
        "name": "elmPackages.elm-review",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/compilers/elm/packages/elm-review/default.nix:36"
      },
      {
        "changelog": "https://github.com/sammcj/gollama/releases/tag/vv2.0.4",
        "name": "gollama",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/go/gollama/package.nix:32"
      },
      {
        "changelog": "https://github.com/control-theory/gonzo/releases/tag/vv0.3.0",
        "name": "gonzo",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/go/gonzo/package.nix:38"
      },
      {
        "changelog": "https://github.com/p-e-w/heretic/releases/tag/vv1.2.0",
        "name": "heretic",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/heretic-llm/default.nix:81"
      },
      {
        "changelog": "https://github.com/acarapetis/jj-pre-push/releases/tag/vv0.4.0",
        "name": "jj-pre-push",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/jj/jj-pre-push/package.nix:52"
      },
      {
        "changelog": "https://github.com/Legit-Labs/legitify/releases/tag/vv1.0.11",
        "name": "legitify",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/le/legitify/package.nix:31"
      },
      {
        "changelog": "https://github.com/nolze/msoffcrypto-tool/blob/vv6.0.0/CHANGELOG.md",
        "name": "msoffcrypto-tool",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/msoffcrypto-tool/default.nix:42"
      },
      {
        "changelog": "https://github.com/musana/mx-takeover/releases/tag/vv0.1.1",
        "name": "mx-takeover",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/mx/mx-takeover/package.nix:27"
      },
      {
        "changelog": "https://github.com/imLinguin/nile/releases/tag/vv1.1.2",
        "name": "nile",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/ni/nile/package.nix:48"
      },
      {
        "changelog": "https://github.com/thearchitector/aiohttp-asgi-connector/releases/tag/vv1.1.2",
        "name": "python313Packages.aiohttp-asgi-connector",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix:39"
      },
      {
        "changelog": "https://github.com/mib1185/aiopegelonline/releases/tag/vv0.1.2",
        "name": "python313Packages.aiopegelonline",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/aiopegelonline/default.nix:42"
      },
      {
        "changelog": "https://github.com/MartinHjelmare/aiovlc/blob/vv0.7.0/CHANGELOG.md",
        "name": "python313Packages.aiovlc",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/aiovlc/default.nix:42"
      },
      {
        "changelog": "https://github.com/almarklein/asgineer/releases/tag/vv0.9.5",
        "name": "python313Packages.asgineer",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/asgineer/default.nix:32"
      },
      {
        "changelog": "https://github.com/jsbronder/asyncio-dgram/blob/vv3.0.0/ChangeLog",
        "name": "python313Packages.asyncio-dgram",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/asyncio-dgram/default.nix:42"
      },
      {
        "changelog": "https://github.com/censys/censys-python/releases/tag/vv2.2.19",
        "name": "python313Packages.censys",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/censys/default.nix:60"
      },
      {
        "changelog": "https://github.com/nexB/container-inspector/releases/tag/vv33.1.0",
        "name": "python313Packages.container-inspector",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/container-inspector/default.nix:41"
      },
      {
        "changelog": "https://github.com/common-workflow-language/cwl-upgrader/releases/tag/vv1.2.15",
        "name": "python313Packages.cwl-upgrader",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/cwl-upgrader/default.nix:47"
      },
      {
        "changelog": "https://github.com/common-workflow-language/cwl-utils/releases/tag/vv0.41",
        "name": "python313Packages.cwl-utils",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/cwl-utils/default.nix:66"
      },
      {
        "changelog": "https://github.com/deschler/django-modeltranslation/blob/vv0.20.3/CHANGELOG.md",
        "name": "python313Packages.django-modeltranslation",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/django-modeltranslation/default.nix:45"
      },
      {
        "changelog": "https://github.com/dnsight/dnsight/releases/tag/vv1.0.2",
        "name": "python313Packages.dnsight",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/dnsight/default.nix:86"
      },
      {
        "changelog": "https://github.com/rnag/dotwiz/blob/vv0.4.0/HISTORY.rst",
        "name": "python313Packages.dotwiz",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/dotwiz/default.nix:33"
      },
      {
        "changelog": "https://github.com/cvzi/flag/releases/tag/vv2.1.0",
        "name": "python313Packages.emoji-country-flag",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/emoji-country-flag/default.nix:36"
      },
      {
        "changelog": "https://github.com/hacf-fr/freebox-api/releases/tag/vv1.3.1",
        "name": "python313Packages.freebox-api",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/freebox-api/default.nix:37"
      },
      {
        "changelog": "https://github.com/p-e-w/heretic/releases/tag/vv1.2.0",
        "name": "python313Packages.heretic-llm",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/heretic-llm/default.nix:81"
      },
      {
        "changelog": "https://github.com/netdevops/hier_config/releases/tag/vv3.6.0",
        "name": "python313Packages.hier-config",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/hier-config/default.nix:35"
      },
      {
        "changelog": "https://github.com/flz/iaqualink-py/releases/tag/vv0.6.0",
        "name": "python313Packages.iaqualink",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/iaqualink/default.nix:44"
      },
      {
        "changelog": "https://github.com/houqp/iris-python-client/blob/vv1.2.0/HISTORY.rst",
        "name": "python313Packages.irisclient",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/irisclient/default.nix:37"
      },
      {
        "changelog": "https://github.com/seanredmond/juliandate/blob/vv1.0.5/HISTORY.MD",
        "name": "python313Packages.juliandate",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/juliandate/default.nix:28"
      },
      {
        "changelog": "https://github.com/PakitoSec/logurich/releases/tag/vv0.9.2",
        "name": "python313Packages.logurich",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/logurich/default.nix:49"
      },
      {
        "changelog": "https://github.com/nolze/msoffcrypto-tool/blob/vv6.0.0/CHANGELOG.md",
        "name": "python313Packages.msoffcrypto-tool",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/msoffcrypto-tool/default.nix:42"
      },
      {
        "changelog": "https://github.com/h2non/pook/blob/vv2.1.6/History.rst",
        "name": "python313Packages.pook",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/pook/default.nix:62"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python313Packages.postgrest",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/postgrest/default.nix:62"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python313Packages.postgrest-py",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/postgrest/default.nix:62"
      },
      {
        "changelog": "https://github.com/adrianschlatter/ppf.datamatrix/releases/tag/vv0.2",
        "name": "python313Packages.ppf-datamatrix",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/ppf-datamatrix/default.nix:29"
      },
      {
        "changelog": "https://github.com/pydicom/pyjpegls/releases/tag/vv1.5.1",
        "name": "python313Packages.pyjpegls",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/pyjpegls/default.nix:49"
      },
      {
        "changelog": "https://github.com/vberlier/pytest-insta/blob/vv0.4.1/CHANGELOG.md",
        "name": "python313Packages.pytest-insta",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/pytest-insta/default.nix:41"
      },
      {
        "changelog": "https://github.com/davidteather/python-obfuscator/releases/tag/vv0.1.0",
        "name": "python313Packages.python-obfuscator",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/python-obfuscator/default.nix:37"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv3.0.0a1/CHANGELOG.md",
        "name": "python313Packages.realtime",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/realtime/default.nix:56"
      },
      {
        "changelog": "https://github.com/soxoj/socid-extractor/blob/vv0.0.28/CHANGELOG.md",
        "name": "python313Packages.socid-extractor",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/socid-extractor/default.nix:39"
      },
      {
        "changelog": "https://github.com/tomwojcik/starlette-context/releases/tag/vv0.5.1",
        "name": "python313Packages.starlette-context",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/starlette-context/default.nix:37"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python313Packages.storage3",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/storage3/default.nix:62"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python313Packages.supabase-auth",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/supabase-auth/default.nix:60"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python313Packages.supabase-functions",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/supabase-functions/default.nix:54"
      },
      {
        "changelog": "https://github.com/JetBrains/teamcity-messages/releases/tag/vv1.33",
        "name": "python313Packages.teamcity-messages",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/teamcity-messages/default.nix:30"
      },
      {
        "changelog": "https://github.com/messense/typst-py/releases/tag/vv0.14.8",
        "name": "python313Packages.typst",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/typst/default.nix:50"
      },
      {
        "changelog": "https://github.com/pogzyb/whodap/releases/tag/vv0.1.15",
        "name": "python313Packages.whodap",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/whodap/default.nix:46"
      },
      {
        "changelog": "https://https://github.com/latk/yaxmldiff.py/blob/vv0.2.0/CHANGELOG.md",
        "name": "python313Packages.yaxmldiff",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/yaxmldiff/default.nix:35"
      },
      {
        "changelog": "https://github.com/thearchitector/aiohttp-asgi-connector/releases/tag/vv1.1.2",
        "name": "python314Packages.aiohttp-asgi-connector",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/aiohttp-asgi-connector/default.nix:39"
      },
      {
        "changelog": "https://github.com/mib1185/aiopegelonline/releases/tag/vv0.1.2",
        "name": "python314Packages.aiopegelonline",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/aiopegelonline/default.nix:42"
      },
      {
        "changelog": "https://github.com/MartinHjelmare/aiovlc/blob/vv0.7.0/CHANGELOG.md",
        "name": "python314Packages.aiovlc",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/aiovlc/default.nix:42"
      },
      {
        "changelog": "https://github.com/almarklein/asgineer/releases/tag/vv0.9.5",
        "name": "python314Packages.asgineer",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/asgineer/default.nix:32"
      },
      {
        "changelog": "https://github.com/jsbronder/asyncio-dgram/blob/vv3.0.0/ChangeLog",
        "name": "python314Packages.asyncio-dgram",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/asyncio-dgram/default.nix:42"
      },
      {
        "changelog": "https://github.com/censys/censys-python/releases/tag/vv2.2.19",
        "name": "python314Packages.censys",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/censys/default.nix:60"
      },
      {
        "changelog": "https://github.com/nexB/container-inspector/releases/tag/vv33.1.0",
        "name": "python314Packages.container-inspector",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/container-inspector/default.nix:41"
      },
      {
        "changelog": "https://github.com/common-workflow-language/cwl-upgrader/releases/tag/vv1.2.15",
        "name": "python314Packages.cwl-upgrader",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/cwl-upgrader/default.nix:47"
      },
      {
        "changelog": "https://github.com/common-workflow-language/cwl-utils/releases/tag/vv0.41",
        "name": "python314Packages.cwl-utils",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/cwl-utils/default.nix:66"
      },
      {
        "changelog": "https://github.com/deschler/django-modeltranslation/blob/vv0.20.3/CHANGELOG.md",
        "name": "python314Packages.django-modeltranslation",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/django-modeltranslation/default.nix:45"
      },
      {
        "changelog": "https://github.com/dnsight/dnsight/releases/tag/vv1.0.2",
        "name": "python314Packages.dnsight",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/dnsight/default.nix:86"
      },
      {
        "changelog": "https://github.com/rnag/dotwiz/blob/vv0.4.0/HISTORY.rst",
        "name": "python314Packages.dotwiz",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/dotwiz/default.nix:33"
      },
      {
        "changelog": "https://github.com/cvzi/flag/releases/tag/vv2.1.0",
        "name": "python314Packages.emoji-country-flag",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/emoji-country-flag/default.nix:36"
      },
      {
        "changelog": "https://github.com/hacf-fr/freebox-api/releases/tag/vv1.3.1",
        "name": "python314Packages.freebox-api",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/freebox-api/default.nix:37"
      },
      {
        "changelog": "https://github.com/p-e-w/heretic/releases/tag/vv1.2.0",
        "name": "python314Packages.heretic-llm",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/heretic-llm/default.nix:81"
      },
      {
        "changelog": "https://github.com/netdevops/hier_config/releases/tag/vv3.6.0",
        "name": "python314Packages.hier-config",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/hier-config/default.nix:35"
      },
      {
        "changelog": "https://github.com/flz/iaqualink-py/releases/tag/vv0.6.0",
        "name": "python314Packages.iaqualink",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/iaqualink/default.nix:44"
      },
      {
        "changelog": "https://github.com/houqp/iris-python-client/blob/vv1.2.0/HISTORY.rst",
        "name": "python314Packages.irisclient",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/irisclient/default.nix:37"
      },
      {
        "changelog": "https://github.com/seanredmond/juliandate/blob/vv1.0.5/HISTORY.MD",
        "name": "python314Packages.juliandate",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/juliandate/default.nix:28"
      },
      {
        "changelog": "https://github.com/PakitoSec/logurich/releases/tag/vv0.9.2",
        "name": "python314Packages.logurich",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/logurich/default.nix:49"
      },
      {
        "changelog": "https://github.com/nolze/msoffcrypto-tool/blob/vv6.0.0/CHANGELOG.md",
        "name": "python314Packages.msoffcrypto-tool",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/msoffcrypto-tool/default.nix:42"
      },
      {
        "changelog": "https://github.com/h2non/pook/blob/vv2.1.6/History.rst",
        "name": "python314Packages.pook",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/pook/default.nix:62"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python314Packages.postgrest",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/postgrest/default.nix:62"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python314Packages.postgrest-py",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/postgrest/default.nix:62"
      },
      {
        "changelog": "https://github.com/adrianschlatter/ppf.datamatrix/releases/tag/vv0.2",
        "name": "python314Packages.ppf-datamatrix",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/ppf-datamatrix/default.nix:29"
      },
      {
        "changelog": "https://github.com/pydicom/pyjpegls/releases/tag/vv1.5.1",
        "name": "python314Packages.pyjpegls",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/pyjpegls/default.nix:49"
      },
      {
        "changelog": "https://github.com/vberlier/pytest-insta/blob/vv0.4.1/CHANGELOG.md",
        "name": "python314Packages.pytest-insta",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/pytest-insta/default.nix:41"
      },
      {
        "changelog": "https://github.com/davidteather/python-obfuscator/releases/tag/vv0.1.0",
        "name": "python314Packages.python-obfuscator",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/python-obfuscator/default.nix:37"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv3.0.0a1/CHANGELOG.md",
        "name": "python314Packages.realtime",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/realtime/default.nix:56"
      },
      {
        "changelog": "https://github.com/soxoj/socid-extractor/blob/vv0.0.28/CHANGELOG.md",
        "name": "python314Packages.socid-extractor",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/socid-extractor/default.nix:39"
      },
      {
        "changelog": "https://github.com/tomwojcik/starlette-context/releases/tag/vv0.5.1",
        "name": "python314Packages.starlette-context",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/starlette-context/default.nix:37"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python314Packages.storage3",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/storage3/default.nix:62"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python314Packages.supabase-auth",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/supabase-auth/default.nix:60"
      },
      {
        "changelog": "https://github.com/supabase/supabase-py/blob/vv2.28.3/CHANGELOG.md",
        "name": "python314Packages.supabase-functions",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/supabase-functions/default.nix:54"
      },
      {
        "changelog": "https://github.com/JetBrains/teamcity-messages/releases/tag/vv1.33",
        "name": "python314Packages.teamcity-messages",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/teamcity-messages/default.nix:30"
      },
      {
        "changelog": "https://github.com/messense/typst-py/releases/tag/vv0.14.8",
        "name": "python314Packages.typst",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/typst/default.nix:50"
      },
      {
        "changelog": "https://github.com/pogzyb/whodap/releases/tag/vv0.1.15",
        "name": "python314Packages.whodap",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/whodap/default.nix:46"
      },
      {
        "changelog": "https://https://github.com/latk/yaxmldiff.py/blob/vv0.2.0/CHANGELOG.md",
        "name": "python314Packages.yaxmldiff",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/development/python-modules/yaxmldiff/default.nix:35"
      },
      {
        "changelog": "https://github.com/doyensec/regexploit/releases/tag/vv1.0.0",
        "name": "regexploit",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/re/regexploit/package.nix:28"
      },
      {
        "changelog": "https://gitlab.com/sequoia-pgp/sequoia-sop/-/blob/vv0.37.3/NEWS",
        "name": "sequoia-sop",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/se/sequoia-sop/package.nix:55"
      },
      {
        "changelog": "https://gitlab.com/sequoia-pgp/sequoia-sop/-/blob/vv0.37.3/NEWS",
        "name": "sequoia-sqop",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/se/sequoia-sop/package.nix:55"
      },
      {
        "changelog": "https://github.com/statping-ng/statping-ng/releases/tag/vv0.93.0",
        "name": "statping-ng",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/st/statping-ng/package.nix:94"
      },
      {
        "changelog": "https://github.com/projectdiscovery/wappalyzergo/releases/tag/vv0.2.77",
        "name": "wappalyzergo",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/wa/wappalyzergo/package.nix:27"
      },
      {
        "changelog": "https://github.com/pervrosen/wtcat/releases/tag/vv0.1.3",
        "name": "wtcat",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/wt/wtcat/package.nix:40"
      },
      {
        "changelog": "https://github.com/hackerschoice/zapper/releases/tag/vv1.1",
        "name": "zapper",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/za/zapper/package.nix:36"
      },
      {
        "changelog": "https://github.com/zmap/zgrab2/releases/tag/vv1.0.0",
        "name": "zgrab2",
        "position": "/home/sigmanificient/repos/nixpkgs/pkgs/by-name/zg/zgrab2/package.nix:25"
      }
    ]

Then i used this open open all the derivation into my nvim:
```
jq '.[].position' out.json | tr -d '"' | cut -f1 -d: | xargs -i nvim {}
```
and finally, as i said above, I made directly a script to open them in firefox :)
```
cat found.json \
  | jq -r '.[].name' \
  | while read -r name; \
    do
      url=$(nix eval --raw -f . "${name}.meta.changelog" 2>/dev/null);
      if [ -n "$url" ];
      then
        firefox "$url"
      fi;
    done
```
