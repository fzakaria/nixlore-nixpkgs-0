From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.llvmlite: 0.44.0 -> 0.45.0rc1; python313Packages.numba: 0.61.2 -> 0.62.0rc1
Date: Wed, 27 Aug 2025 01:28:56 +0000
Message-ID: <437152.c3226399085@nixpkgs.nixlore.dev>
In-Reply-To: <437152@nixpkgs.nixlore.dev>
References: <437152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437152#issuecomment-3226399085
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparent regressions, though I think many of these are just timeouts of flakiness/timeout on Python builds:

```
✔  beets-2.3.1  2025-08-25  https://hydra.nixos.org/build/305563412
✔  beets-2.3.1  2025-08-25  https://hydra.nixos.org/build/305563614
✔  exo-0.0.14-alpha  2025-08-26  https://hydra.nixos.org/build/306059409
✔  pianotrans-1.0.1  2025-08-24  https://hydra.nixos.org/build/305636727
✔  pitivi-2023.03  2025-08-25  https://hydra.nixos.org/build/305636740
✔  python3.12-librosa-0.11.0  2025-08-25  https://hydra.nixos.org/build/305647222
✔  python3.12-piano-transcription-inference-0.0.6  2025-08-25  https://hydra.nixos.org/build/305650491
✔  python3.12-pyannote-audio-3.3.2  2025-08-26  https://hydra.nixos.org/build/306060614
✔  python3.12-scanpy-1.11.4  2025-08-25  https://hydra.nixos.org/build/306009391
✔  python3.12-tinygrad-0.11.0  2025-08-25  https://hydra.nixos.org/build/306009493
✔  python3.12-torch-audiomentations-0.12.0  2025-08-24  https://hydra.nixos.org/build/305656500
✔  python3.12-torchcrepe-0.0.24  2025-08-25  https://hydra.nixos.org/build/305656566
✔  python3.12-torchlibrosa-0.1.0  2025-08-25  https://hydra.nixos.org/build/305656531
✔  python3.13-librosa-0.11.0  2025-08-25  https://hydra.nixos.org/build/305666472
✔  python3.13-piano-transcription-inference-0.0.6  2025-08-25  https://hydra.nixos.org/build/305669732
✔  python3.13-pyannote-audio-3.3.2  2025-08-25  https://hydra.nixos.org/build/306009992
✔  python3.13-scanpy-1.11.4  2025-08-25  https://hydra.nixos.org/build/306010085
✔  python3.13-tinygrad-0.11.0  2025-08-26  https://hydra.nixos.org/build/306061615
✔  python3.13-torch-audiomentations-0.12.0  2025-08-25  https://hydra.nixos.org/build/305675641
✔  python3.13-torchcrepe-0.0.24  2025-08-25  https://hydra.nixos.org/build/305675685
✔  python3.13-torchlibrosa-0.1.0  2025-08-25  https://hydra.nixos.org/build/305675658
✔  supergee-0-unstable-2023-11-21  2025-08-25  https://hydra.nixos.org/build/305688965
✔  whisper-ctranslate2-0.5.4  2025-08-25  https://hydra.nixos.org/build/306010620
```
