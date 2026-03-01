From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama
Date: Sun, 01 Mar 2026 15:28:06 +0000
Message-ID: <463131.c3980293208@nixpkgs.nixlore.dev>
In-Reply-To: <463131@nixpkgs.nixlore.dev>
References: <463131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463131#issuecomment-3980293208
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petrzjunior It looks like it *was* passing recently, but the most recent build now fails: https://hydra.nixos.org/build/323047527/log

Running a review on this PR anyway, as it seems likely to be a new issue.

```console
$ hydra-check ollama
Build Status for ollama.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/ollama.aarch64-darwin
✖ (Failed)  ollama-0.17.4  2026-03-01  https://hydra.nixos.org/build/323047527
✔           ollama-0.17.0  2026-02-27  https://hydra.nixos.org/build/322988816
✔           ollama-0.15.6  2026-02-24  https://hydra.nixos.org/build/322374309
✔           ollama-0.15.6  2026-02-15  https://hydra.nixos.org/build/321822771
✔           ollama-0.15.6  2026-02-11  https://hydra.nixos.org/build/321684842
✔           ollama-0.15.5  2026-02-07  https://hydra.nixos.org/build/321121481
✔           ollama-0.15.4  2026-02-03  https://hydra.nixos.org/build/320846369
✔           ollama-0.15.2  2026-01-29  https://hydra.nixos.org/build/320729829
✔           ollama-0.15.1  2026-01-27  https://hydra.nixos.org/build/320479764
✔           ollama-0.14.3  2026-01-23  https://hydra.nixos.org/build/319987655

Links:
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/ollama.aarch64-darwin/all (all builds)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/ollama.aarch64-darwin/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/ollama.aarch64-darwin/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...

input: nixpkgs
type: Git checkout
value: https://github.com/nixos/nixpkgs.git
revision: 7fc4b10c78081afabf0104d26af975ca7c34466c
store_path: /nix/store/085d38i0a500qbskbpwm14pqkh13m1d3-source

input: officialRelease
type: Boolean
value: false
```
