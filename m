From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: stackage LTS 24.16 -> LTS 24.19
Date: Wed, 26 Nov 2025 15:00:07 +0000
Message-ID: <460624.c3581717459@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624#issuecomment-3581717459
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Maybe we should merge the -fexternal-interpreter stuff, too? Edit: I see you're considering it already. I think we can go ahead when you feel okay with it and iterate on it. The PR has become impossible to work with due to the very long history and many force pushes.

Ideally, we bump pkgsStatic to 9.10 since that seems to be possible. The problem with going newer is that less stuff will work in general. In my experience older package set have more working packages than newer than default package sets.
