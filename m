From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Sun, 08 Nov 2026 18:10:08 +0000
Message-ID: <569784.c6725157303@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6725157303
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thing this wasn't merged, it would have immediately become broken: `master` now builds Rust `-sys` libraries against system libs. So the Rust build now needs `pkg-config` and the system libraries to link against: `oniguruma` and `sqlite`.
