From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] haskellPackages: disable tests on platforms where inspection-testing is unsupported
Date: Sat, 07 Nov 2026 07:34:43 +0000
Message-ID: <582880.c6703975982@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880#issuecomment-6703975982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going to make use of this extensively, I think we should:
- override `inspection-testing`'s supported platforms instead of marking it broken for all others
- use `lib.meta.availableOn` instead of checking the broken flag manually
