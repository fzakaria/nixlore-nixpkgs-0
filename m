From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: sandbox profile no longer required on darwin
Date: Sun, 12 Jul 2026 02:56:57 +0000
Message-ID: <540844.c4949709077@nixpkgs.nixlore.dev>
In-Reply-To: <540844@nixpkgs.nixlore.dev>
References: <540844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540844#issuecomment-4949709077
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, should probably wait on this until https://github.com/NixOS/nixpkgs/issues/540682 is merged; I can currently build as per above, but `nixpkgs-review` fails with the `BPT trap: 5` error that is affecting a bunch of darwin packages right now.
