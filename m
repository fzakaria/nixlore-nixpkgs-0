From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add jeyemwey; python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3,cmd2_3}: init
Date: Fri, 13 Nov 2026 21:51:27 +0000
Message-ID: <579111.c6865806606@nixpkgs.nixlore.dev>
In-Reply-To: <579111@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111#issuecomment-6865806606
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 9e61f7ee2d31d7f8b9d019df2953bc488ebb195c → a4f7678f4a8c44b22d6dccdb6f3275f7f42702e1
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 9e61f7ee2d31d7f8b9d019df2953bc488ebb195c --head 9dd58c067f99a3777b6f5577e1db9cc13f6836ef --patch 9dd58c067f99a3777b6f5577e1db9cc13f6836ef...a4f7678f4a8c44b22d6dccdb6f3275f7f42702e1
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 6 packages
- `python313Packages.cmd2_3`
- `python313Packages.pyosmocom`
- `python313Packages.smpp-twisted3`
- `python314Packages.cmd2_3`
- `python314Packages.pyosmocom`
- `python314Packages.smpp-twisted3`

❌ → ✅ · 2 packages
- `python313Packages.pysim`
- `python314Packages.pysim`

### `aarch64-linux`

➖ → ✅ · 6 packages
- `python313Packages.cmd2_3`
- `python313Packages.pyosmocom`
- `python313Packages.smpp-twisted3`
- `python314Packages.cmd2_3`
- `python314Packages.pyosmocom`
- `python314Packages.smpp-twisted3`

❌ → ✅ · 2 packages
- `python313Packages.pysim`
- `python314Packages.pysim`

### `aarch64-darwin`

❌ → ❌ · 6 packages
- `python313Packages.openstacksdk.tests.tests`
- `python313Packages.otcextensions`
- `python313Packages.pysim`
- `python314Packages.openstacksdk.tests.tests`
- `python314Packages.otcextensions`
- `python314Packages.pysim`

✅ → ✅ · 121 packages (120 unique)
- `barbicanclient`
- `bashate`
- `glanceclient`
- `heatclient`
- `html5validator`
- `ironicclient`
- `jenkins-job-builder`
- `kolla`
- `magnumclient`
- `manilaclient.tests.tests` = `python313Packages.python-manilaclient.tests.tests`
- `manilaclient`
- `mistralclient`
- `neutronclient`
- `openstackclient-full`
- `openstackclient`
- `prowler`
- `python313Packages.aodhclient`
- `python313Packages.cliff.tests.pytest`
- `python313Packages.cliff`
- `python313Packages.cmd2_4`
- `python313Packages.hacking`
- `python313Packages.jenkins-job-builder`
- `python313Packages.keystoneauth1`
- `python313Packages.openstacksdk`
- `python313Packages.os-client-config`
- `python313Packages.osc-lib`
- `python313Packages.osc-placement`
- `python313Packages.oslo-concurrency`
- `python313Packages.oslo-config.tests.tests`
- `python313Packages.oslo-config`
- `python313Packages.oslo-context`
- `python313Packages.oslo-db`
- `python313Packages.oslo-i18n`
- `python313Packages.oslo-log`
- `python313Packages.oslo-metrics`
- `python313Packages.oslo-serialization`
- `python313Packages.oslo-utils`
- `python313Packages.osprofiler`
- `python313Packages.pyghmi`
- `python313Packages.python-barbicanclient`
- `python313Packages.python-cinderclient`
- `python313Packages.python-designateclient`
- `python313Packages.python-glanceclient`
- `python313Packages.python-heatclient`
- `python313Packages.python-ironicclient`
- `python313Packages.python-jenkins`
- `python313Packages.python-keystoneclient`
- `python313Packages.python-magnumclient`
- `python313Packages.python-manilaclient`
- `python313Packages.python-mistralclient`
- `python313Packages.python-neutronclient`
- `python313Packages.python-novaclient`
- `python313Packages.python-octaviaclient.tests.tests`
- `python313Packages.python-octaviaclient`
- `python313Packages.python-openstackclient`
- `python313Packages.python-swiftclient`
- `python313Packages.python-troveclient`
- `python313Packages.python-watcherclient`
- `python313Packages.python-zaqarclient`
- `python313Packages.python-zunclient`
- `python313Packages.reno`
- `python313Packages.stestr.tests.tests`
- `python313Packages.stestrCheckHook`
- `python313Packages.stestr`
- `python313Packages.tempest`
- `python314Packages.aodhclient`
- `python314Packages.cliff.tests.pytest`
- `python314Packages.cliff`
- `python314Packages.cmd2_4`
- `python314Packages.hacking`
- `python314Packages.jenkins-job-builder`
- `python314Packages.keystoneauth1`
- `python314Packages.openstacksdk`
- `python314Packages.os-client-config`
- `python314Packages.osc-lib`
- `python314Packages.osc-placement`
- `python314Packages.oslo-concurrency`
- `python314Packages.oslo-config.tests.tests`
- `python314Packages.oslo-config`
- `python314Packages.oslo-context`
- `python314Packages.oslo-db`
- `python314Packages.oslo-i18n`
- `python314Packages.oslo-log`
- `python314Packages.oslo-metrics`
- `python314Packages.oslo-serialization`
- `python314Packages.oslo-utils`
- `python314Packages.osprofiler`
- `python314Packages.pyghmi`
- `python314Packages.python-barbicanclient`
- `python314Packages.python-cinderclient`
- `python314Packages.python-designateclient`
- `python314Packages.python-glanceclient`
- `python314Packages.python-heatclient`
- `python314Packages.python-ironicclient`
- `python314Packages.python-jenkins`
- `python314Packages.python-keystoneclient`
- `python314Packages.python-magnumclient`
- `python314Packages.python-manilaclient.tests.tests`
- `python314Packages.python-manilaclient`
- `python314Packages.python-mistralclient`
- `python314Packages.python-neutronclient`
- `python314Packages.python-novaclient`
- `python314Packages.python-octaviaclient.tests.tests`
- `python314Packages.python-octaviaclient`
- `python314Packages.python-openstackclient`
- `python314Packages.python-swiftclient`
- `python314Packages.python-troveclient`
- `python314Packages.python-watcherclient`
- `python314Packages.python-zaqarclient`
- `python314Packages.python-zunclient`
- `python314Packages.reno`
- `python314Packages.stestr.tests.tests`
- `python314Packages.stestrCheckHook`
- `python314Packages.stestr`
- `python314Packages.tempest`
- `reno`
- `swiftclient`
- `troveclient`
- `watcherclient`
- `zunclient`

➖ → ✅ · 6 packages
- `python313Packages.cmd2_3`
- `python313Packages.pyosmocom`
- `python313Packages.smpp-twisted3`
- `python314Packages.cmd2_3`
- `python314Packages.pyosmocom`
- `python314Packages.smpp-twisted3`
