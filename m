From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkcs11-provider: Fails to build on aarch64-darwin
Date: Mon, 09 Mar 2026 07:43:04 +0000
Message-ID: <473552.c4021787102@nixpkgs.nixlore.dev>
In-Reply-To: <473552@nixpkgs.nixlore.dev>
References: <473552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473552#issuecomment-4021787102
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#498152 updates to v1.2 and fixes Darwin. Checked it on the aarch64 community builder. This is backportable since 1.2 mostly is just bugfixes (including one I made which fixes 32 character PINs).
