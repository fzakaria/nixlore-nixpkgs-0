From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Mon, 26 Jan 2026 05:09:35 +0000
Message-ID: <483875.c3797919994@nixpkgs.nixlore.dev>
In-Reply-To: <483875@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#issuecomment-3797919994
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note to reviewers:
There are duplicate `wrapQtAppsHook` in some packages `nativeBuildInputs`. Deduping them would have caused rebuilds.
