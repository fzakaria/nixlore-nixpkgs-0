From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: remove verify key for matrix.org
Date: Sat, 21 Nov 2026 10:04:10 +0000
Message-ID: <591067.c7060985997@nixpkgs.nixlore.dev>
In-Reply-To: <591067@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067#issuecomment-7060985997
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Context on this: https://github.com/matrix-org/synapse/issues/5351

Why are we not dropping the old, rotated key from the config while we are adding the new one? Imho it doesn't make anything work that otherwise would not work.
