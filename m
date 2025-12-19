From: "fvj" <fvj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mochi: 1.18.11 -> 1.20.5
Date: Fri, 19 Dec 2025 00:28:50 +0000
Message-ID: <471687.c3672861840@nixpkgs.nixlore.dev>
In-Reply-To: <471687@nixpkgs.nixlore.dev>
References: <471687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471687#issuecomment-3672861840
X-GitHub-Login: fvj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@milomc123 thanks; as I understand it, the darwin one should then also differentiate between intel-based machines and arm machines, correct? though the arm-based ones should be able to run the x64 artifacts through rosetta, there's a package for ARM. so, ideally, this would only be available for `x86-64-linux` and for both `{x86-64,aarch64}-darwin`, correct?
