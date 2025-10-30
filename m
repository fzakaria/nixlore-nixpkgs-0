From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosign
Date: Thu, 30 Oct 2025 10:07:00 +0000
Message-ID: <456842.c3467117934@nixpkgs.nixlore.dev>
In-Reply-To: <456842@nixpkgs.nixlore.dev>
References: <456842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456842#issuecomment-3467117934
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the go 1.25.2 regression, resolved in go 1.25.3 which has made it's way to 25.05 before unstable!

https://github.com/NixOS/nixpkgs/pull/449539#issuecomment-3419576504

https://github.com/NixOS/nixpkgs/issues/456759
