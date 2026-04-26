From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fixed-point args for derivation builders
Date: Sun, 26 Apr 2026 19:43:40 +0000
Message-ID: <489490.c4322850342@nixpkgs.nixlore.dev>
In-Reply-To: <489490@nixpkgs.nixlore.dev>
References: <489490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489490#issuecomment-4322850342
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`writeTextFile` has not yet support fixed-point arguments before PR #513709 gets merged. It adds such support without rebuilds, with all rebuilds done in PR #458888.
- #458888 
- #513709
