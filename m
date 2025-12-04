From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-open
Date: Thu, 04 Dec 2025 20:45:12 +0000
Message-ID: <467145.c3614256766@nixpkgs.nixlore.dev>
In-Reply-To: <467145@nixpkgs.nixlore.dev>
References: <467145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467145#issuecomment-3614256766
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, as mentioned in by #467814 and in https://github.com/NixOS/nixpkgs/issues/467145#issuecomment-3603995380 by @ryand56;

This has been caused by [a breaking change in the `get_dev_pagemap` API](https://github.com/NVIDIA/open-gpu-kernel-modules/commit/3e230516034d29e84ca023fe95e284af5cd5a065)

_Different than #429624_
