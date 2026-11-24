From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: add SEV-SNP support
Date: Tue, 24 Nov 2026 07:36:39 +0000
Message-ID: <590802.c7125177413@nixpkgs.nixlore.dev>
In-Reply-To: <590802@nixpkgs.nixlore.dev>
References: <590802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590802#issuecomment-7125177413
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added override flags for the features. Still enabled by default.

> It does appear both need runtime flags to enable.

AFAIK they do need to be explicitly activated at runtime.

`sev_snp`: Requires `--platform sev_snp=on`. This one needs host hardware support.

`fw_cfg`: Requires `--fw-cfg-config`. Omitting the flag disables the fw_cfg device, and `--fw-cfg-config ""` enables the device with default settings.
