From: "rzmapp" <rzmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container: (apple) `container machine create` failure (shebang change leaking into guest)
Date: Wed, 21 Oct 2026 13:22:04 +0000
Message-ID: <546810.c6317142921@nixpkgs.nixlore.dev>
In-Reply-To: <546810@nixpkgs.nixlore.dev>
References: <546810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546810#issuecomment-6317142921
X-GitHub-Login: rzmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have not tested, but likely fixed since https://github.com/NixOS/nixpkgs/commit/818407823cce3ed88e0f0b543c9a82d37472f56a, which has `dontPatchShebangs = true;`
