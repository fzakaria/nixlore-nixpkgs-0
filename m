From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nb-cli: 1.4.2 -> 1.5.0; python313Packages.nonestorage: init at 0.1.0
Date: Thu, 06 Nov 2025 15:53:01 +0000
Message-ID: <456945.r3428990853@nixpkgs.nixlore.dev>
In-Reply-To: <456945@nixpkgs.nixlore.dev>
References: <456945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456945#pullrequestreview-3428990853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ofborg fails to build:
```
Successfully built nb_cli-1.5.0-py3-none-any.whl
Finished creating a wheel...
/build/nb_cli-1.5.0/dist /build/nb_cli-1.5.0
Unpacking to: unpacked/nb_cli-1.5.0...OK
Repacking wheel as ./nb_cli-1.5.0-py3-none-any.whl...OK
/build/nb_cli-1.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nb_cli-1.5.0-py3-none-any.whl
  - noneprompt<1.0.0,>=0.1.10 not satisfied by version 0.1.9
  - nonestorage not installed
  - textual not installed
error: builder for '/nix/store/020gahs13lbim1wcc6j3x6pc4hjl1wqf-nb-cli-1.5.0.drv' failed with exit code 1;
```
