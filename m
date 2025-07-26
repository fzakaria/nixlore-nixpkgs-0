From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ssl_ecdh_curve to recommendedTlsSettings, remove ssl_stapling
Date: Sat, 26 Jul 2025 18:07:08 +0000
Message-ID: <428594.c3122191522@nixpkgs.nixlore.dev>
In-Reply-To: <428594@nixpkgs.nixlore.dev>
References: <428594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428594#issuecomment-3122191522
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just created the branch/commit to remove the `ssl_stapling` and only then decided to look at the PRs - thx for beating me to it!

On adding the `ssl_ecdh_curve` again: I don't know anything about it, but in 4ed98d69ed434451c597168e77af8a12d69beaae @emilazy removed it mentioning https://github.com/mozilla/server-side-tls/issues/189
