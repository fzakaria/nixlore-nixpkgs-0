From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: specify path to utmp helper
Date: Sun, 20 Jul 2025 13:57:59 +0000
Message-ID: <426058.r3036032175@nixpkgs.nixlore.dev>
In-Reply-To: <426058@nixpkgs.nixlore.dev>
References: <426058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426058#pullrequestreview-3036032175
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would probably preferrable to have this wired up via a `nixos` module which can be conditional on utmp actually being enabled (and can get the paths from the current config).

One problem with this approach is that the helper path won't necessarily match the expected helper type which is auto discovered based on platform.
