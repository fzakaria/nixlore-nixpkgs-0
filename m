From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime-1.24.4
Date: Mon, 11 May 2026 14:09:46 +0000
Message-ID: <517434.c4421481225@nixpkgs.nixlore.dev>
In-Reply-To: <517434@nixpkgs.nixlore.dev>
References: <517434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517434#issuecomment-4421481225
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/6cbb6543-fdbb-48be-b2ec-8eba21e1be50

Cannot reproduce on my end, spiked at ~82GB RAM for me on x86_64-linux and builds fine. Do you have an OOM killer set (on accident)? Maybe try with zram? Garnix has this cached so you can potentially add them as a substitute.
