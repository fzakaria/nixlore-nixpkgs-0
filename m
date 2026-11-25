From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spfft/sirius/cp2k: fix rocm build support
Date: Wed, 25 Nov 2026 13:41:26 +0000
Message-ID: <592129.c7164145418@nixpkgs.nixlore.dev>
In-Reply-To: <592129@nixpkgs.nixlore.dev>
References: <592129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592129#issuecomment-7164145418
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `clr` needing to be in nativeBuildInputs + buildInputs being a requirement for only semi recent builds is curious. I don't have a ready explanation. Investigating that issue is left to another time.

As far as I understand it, it provides a compiler component (hence `nativeBuildInputs`) as well as runtime libs (hence `buildInputs`). For the same reason `mpi` also appears twice.
