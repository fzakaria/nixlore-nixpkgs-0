From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensoflow: mark as broken if no AVX2 support
Date: Thu, 26 Mar 2026 20:56:24 +0000
Message-ID: <480645.r4017301828@nixpkgs.nixlore.dev>
In-Reply-To: <480645@nixpkgs.nixlore.dev>
References: <480645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480645#pullrequestreview-4017301828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

On almost any system ``stdenv.hostPlatform.avx2Support`` will be false as that requires explicit configuration most systems will not have. Actually my AMD Ryzen with znver5 has that also false because it would trigger many rebuilds.
