From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] beamPackages.elixir: 1.18.5 -> 1.18.6, 1.19.6 -> 1.19.7, 1.20.4 -> 1.20.5
Date: Fri, 30 Oct 2026 21:07:46 +0000
Message-ID: <581101.c6533483544@nixpkgs.nixlore.dev>
In-Reply-To: <581101@nixpkgs.nixlore.dev>
References: <581101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581101#issuecomment-6533483544
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581101 --additional-package pleroma.tests --additional-package plausible.tests`
Commit: `7c53cb868ad415f2988f5e702d594223f1e9e50d`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  ✅ 2 tests built:

- plausible.tests.plausible
- pleroma.tests.pleroma

  ✅ 53 packages built:

- elixir (beam27Packages.elixir, elixir_1_18)
- beam27Packages.elixir_1_20
- elixir-ls (beam27Packages.elixir-ls)
- beam27Packages.elixir_1_19
- beam27Packages.hex
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam28Packages.elixir_1_20
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.expert
- beam28Packages.hex
- beam28Packages.ex_doc
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.hex
- beam29Packages.livebook
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beamMinimal27Packages.livebook
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir_1_20
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.hex
- beam28Packages.livebook
- mix2nix
- beam28Packages.expert
- beam27Packages.livebook
- plausible
- beamMinimal29Packages.livebook
- pinchflat
- protoc-gen-elixir
- rabbitmq-server
- pleroma
- mobilizon

---
### `aarch64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  ❌ 2 packages failed to build:

- plausible.tests.plausible
- pleroma.tests.pleroma

  ✅ 53 packages built:

- beam27Packages.elixir_1_20
- beam27Packages.elixir_1_19
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam28Packages.elixir_1_20
- beam27Packages.hex
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.ex_doc
- beam28Packages.expert
- beam29Packages.hex
- beam29Packages.livebook
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beamMinimal27Packages.livebook
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir_1_20
- beam29Packages.expert
- beamMinimal28Packages.expert
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.hex
- beamMinimal29Packages.livebook
- ex_doc (beam27Packages.ex_doc)
- mix2nix
- beam27Packages.livebook
- plausible
- beam27Packages.expert
- beamMinimal28Packages.ex_doc
- protoc-gen-elixir
- rabbitmq-server
- mobilizon
- pleroma
- pinchflat

---

plausible.tests.plausible
<pre>machine # [ 3493.765661] postgres[9309]: [9309] FATAL:  database &quot;postgres&quot; does not exist
machine # [ 3494.850820] postgres[9313]: [9313] FATAL:  database &quot;postgres&quot; does not exist
machine # [ 3495.168511] clickhouse-server[798]: 2026.10.30 21:07:29.982415 [ 1413 ] {BgSchPool::7229da9a-e28f-494b-9d40-0d257de4c35b} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3495.965138] postgres[9317]: [9317] FATAL:  database &quot;postgres&quot; does not exist
machine # [ 3496.931995] clickhouse-server[798]: 2026.10.30 21:07:31.979785 [ 1483 ] {BgSchPool::9880d2fa-1994-493f-ada0-c7cb80b798d1} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3497.021058] clickhouse-server[798]: 2026.10.30 21:07:31.985961 [ 1389 ] {BgSchPool::15240ac7-5967-481f-92d1-3a838ab654e7} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3497.707160] clickhouse-server[798]: 2026.10.30 21:07:32.000309 [ 1413 ] {BgSchPool::1a74546d-696d-4e5e-907f-70de37391432} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3498.419603] postgres[9321]: [9321] FATAL:  database &quot;postgres&quot; does not exist
machine # [ 3498.697859] postgres[9325]: [9325] FATAL:  database &quot;postgres&quot; does not exist
machine # [ 3499.530285] clickhouse-server[798]: 2026.10.30 21:07:34.741129 [ 1465 ] {BgSchPool::4edb1445-3819-4b0b-beaa-33b727fd1ae2} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3500.409811] postgres[9329]: [9329] FATAL:  database &quot;postgres&quot; does not exist
machine # [ 3501.215196] clickhouse-server[798]: 2026.10.30 21:07:35.212228 [ 1336 ] {BgSchPool::d02d52dd-f1fb-410b-9ab0-c6912bbdb706} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3501.781954] postgres[9333]: [9333] FATAL:  database &quot;postgres&quot; does not exist
machine # [ 3502.635362] clickhouse-server[798]: 2026.10.30 21:07:37.451138 [ 1381 ] {BgSchPool::62e14219-dc79-4e2b-bdfd-fa9c2aa945bc} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
timeout reached; test terminating...
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/vilynzly1pyhawy04ljmrp7n9ffr24qy-python3-3.13.17/bin/python3.13)
cleanup
kill QemuMachine (pid 13)
Terminated                 /nix/store/mwxxa90v8bi1ak2k1zc7772v2gn76a2z-nixos-test-driver-plausible/bin/nixos-test-driver -o $out</pre>

pleroma.tests.pleroma
<pre>pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 12)
pleroma # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/vilynzly1pyhawy04ljmrp7n9ffr24qy-python3-3.13.17/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
Terminated                 /nix/store/36kx5fhibxmsqppvv9i8w0pzzaki9fcs-nixos-test-driver-pleroma/bin/nixos-test-driver -o $out</pre>
