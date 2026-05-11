From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.viser: 1.0.20 -> 1.0.27 + clean
Date: Mon, 11 May 2026 00:24:52 +0000
Message-ID: <514883.c4416745131@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883#issuecomment-4416745131
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems `$PYTHONPATH` is being set to a bunch of unrelated python3.13 packages and not the python3.14 build inputs, perhaps they are propagated in from some dependency?
