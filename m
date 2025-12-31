From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-cli: fix eval on Darwin
Date: Wed, 31 Dec 2025 10:10:30 +0000
Message-ID: <475529.c3701893638@nixpkgs.nixlore.dev>
In-Reply-To: <475529@nixpkgs.nixlore.dev>
References: <475529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475529#issuecomment-3701893638
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to, but I don't have a Darwin system - I made this PR because https://github.com/NixOS/nixpkgs/pull/475478 exposed a similar problem and this provides a similar fix. Originally I'd expected this to be flagged by CI eval on https://github.com/NixOS/nixpkgs/pull/472529 , but apparently that is not as conclusive as I'd hoped.
