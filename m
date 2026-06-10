From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] matrix-synapse-unwrapped: 1.153.0 -> 1.154.0
Date: Wed, 10 Jun 2026 06:39:33 +0000
Message-ID: <528881.c4667285663@nixpkgs.nixlore.dev>
In-Reply-To: <528881@nixpkgs.nixlore.dev>
References: <528881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528881#issuecomment-4667285663
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I am getting this now (I believe as a result of this change):

```
Jun 10 06:01:26 fwminex deployerbot-start[1454378]: error: Cannot build '/nix/store/20aykzzp29sbj19xvr1yxsksph7p8l29-matrix-synapse-1.154.0.drv'.
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        Reason: builder failed with exit code 1.
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        Output paths:
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:          /nix/store/4hx3y1c7anxnzxxavsjzdyph72cs6cl0-matrix-synapse-1.154.0-dist
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:          /nix/store/slvzzfrrdcxvsck2i2filggqrsrs2h3b-matrix-synapse-1.154.0
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        Last 21 log lines:
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing python-remove-tests-dir-hook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing python-catch-conflicts-hook.sh
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing python-remove-bin-bytecode-hook.sh
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing pypa-build-hook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Using pypaBuildPhase
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing python-runtime-deps-check-hook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Using pythonRuntimeDepsCheckHook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing pypa-install-hook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Using pypaInstallPhase
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing python-imports-check-hook.sh
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Using pythonImportsCheckPhase
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing python-namespaces-hook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Sourcing python-catch-conflicts-hook.sh
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Running phase: unpackPhase
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > unpacking source archive /nix/store/pqwnq46daknk91av05c9bqsqa73v4hpz-source
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > source root is source
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Executing cargoSetupPostUnpackHook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Finished cargoSetupPostUnpackHook
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > Running phase: patchPhase
Jun 10 06:01:26 fwminex deployerbot-start[1454378]:        > substituteStream() in derivation matrix-synapse-1.154.0: ERROR: pattern attrs\>=26.1.0\,\!=21.1.0 doesn't match anything in file 'pyproject.toml
```
