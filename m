From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine64: aarch64-darwin build?
Date: Mon, 25 May 2026 22:57:25 +0000
Message-ID: <524221.c4537810035@nixpkgs.nixlore.dev>
In-Reply-To: <524221@nixpkgs.nixlore.dev>
References: <524221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524221#issuecomment-4537810035
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both. Wine itself doesn’t include Intel emulation. That’s accomplished via a FEX DLL, which requires a working Wine for Arm64.
