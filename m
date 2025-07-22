From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dmsuite: init at 0.3.0
Date: Tue, 22 Jul 2025 14:41:55 +0000
Message-ID: <426180.c3103083785@nixpkgs.nixlore.dev>
In-Reply-To: <426180@nixpkgs.nixlore.dev>
References: <426180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426180#issuecomment-3103083785
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably because aarch64-darwin uses a different BLAS backend. A slightly larger error than the allowed range, in the third-order derivative, is not a serious problem, so maybe we just disable the test and mention it to upstream.
