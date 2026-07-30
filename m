From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: fix gpuCheck metadata check
Date: Thu, 30 Jul 2026 07:33:42 +0000
Message-ID: <547327.c5127971331@nixpkgs.nixlore.dev>
In-Reply-To: <547327@nixpkgs.nixlore.dev>
References: <547327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547327#issuecomment-5127971331
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restored the `gpuCheck` pname and disabled the metadata check specifically for this test derivation. Its installed metadata still identifies the package as `torchaudio`, so the check is not meaningful after renaming the test derivation.
