From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: migrate from tensorflow to ai-edge-litert
Date: Thu, 15 Jan 2026 16:39:23 +0000
Message-ID: <480163.c3755779571@nixpkgs.nixlore.dev>
In-Reply-To: <480163@nixpkgs.nixlore.dev>
References: <480163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480163#issuecomment-3755779571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested against Coral M.2 PCIe NPU.
```
[2026-01-15 16:02:18] detector.coral                 INFO    : Starting detection process: 1522327
[2026-01-15 16:02:18] frigate.detectors.plugins.edgetpu_tfl INFO    : Attempting to load TPU as pci
[2026-01-15 16:02:18] frigate.app                    INFO    : Output process started: 1522343
INFO: Created TensorFlow Lite XNNPACK delegate for CPU.
[2026-01-15 16:02:18] frigate.detectors.plugins.edgetpu_tfl INFO    : TPU found
```
https://github.com/user-attachments/assets/a2f06074-5c54-4ceb-bf88-8e7e7c759d96

Also allows enabling enrichments (sematic search and other classifications):

https://github.com/user-attachments/assets/1673a89d-d95a-4b5e-8c5a-53465de58f08

https://github.com/user-attachments/assets/a32b4390-2e8f-4656-adbc-f91f83c7593d
