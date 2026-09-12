From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: use cu130 wheels to match torch
Date: Sat, 12 Sep 2026 12:14:19 +0000
Message-ID: <558343.c5645814826@nixpkgs.nixlore.dev>
In-Reply-To: <558343@nixpkgs.nixlore.dev>
References: <558343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558343#issuecomment-5645814826
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage, could you please take a look? I rebased this onto the current torch-bin 2.13.0 package and rechecked that `torchaudio` still selects cu128 while torch and `torchvision` select `cu130`. The required CI checks pass
