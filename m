From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.vllm: 0.14.0 -> 0.15.1
Date: Sun, 25 Jan 2026 01:12:02 +0000
Message-ID: <483505.c3795790889@nixpkgs.nixlore.dev>
In-Reply-To: <483505@nixpkgs.nixlore.dev>
References: <483505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483505#issuecomment-3795790889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `torchrl` fails because its dependency `pygame` is broken (see https://github.com/NixOS/nixpkgs/pull/483784, merged in `python-updates`)
- the cuda build is broken because of `bitsandbytes` (see https://github.com/NixOS/nixpkgs/pull/483507)
