From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metadata: fix build with ffmpeg 8.1
Date: Sun, 24 May 2026 10:59:57 +0000
Message-ID: <523282.r4352253663@nixpkgs.nixlore.dev>
In-Reply-To: <523282@nixpkgs.nixlore.dev>
References: <523282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523282#pullrequestreview-4352253663
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it maybe preferable to use `cargoPatches` instead of vendoring the entire 1k loc Cargo.lock
