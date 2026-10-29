From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: 4.0.0 -> 4.3.0
Date: Thu, 29 Oct 2026 21:56:01 +0000
Message-ID: <577969.c6509237305@nixpkgs.nixlore.dev>
In-Reply-To: <577969@nixpkgs.nixlore.dev>
References: <577969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577969#issuecomment-6509237305
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only tested bruno at first, and the update broke bruno-cli. Pushed a fix in the second commit. It now inherits `npmDepsFetcherVersion` and gets the same `bruno-sqlite` prepare patch. Good to go now, both build and run.
