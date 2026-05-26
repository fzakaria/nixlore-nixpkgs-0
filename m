From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 26 May 2026 19:40:31 +0000
Message-ID: <517991.c4548002509@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4548002509
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there's a line in the source that bails out (with some strong language) if there's no NV space to store the wrapped key. That's why tzpfms is so useful IMHO, it just uses the zfs dataset properties and the TPM to basically approximate BitLocker.
