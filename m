From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: remove verify key for matrix.org
Date: Sun, 22 Nov 2026 23:55:12 +0000
Message-ID: <591067.c7087929029@nixpkgs.nixlore.dev>
In-Reply-To: <591067@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067#issuecomment-7087929029
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record:

We had https://github.com/NixOS/nixpkgs/pull/232837 in 2023 and back then we opted to keep the matrix.org keys because upstream's example docker config also did[^1], despite the warning already being in the upstream docs. Great to see this land now!

[^1]: https://github.com/NixOS/nixpkgs/pull/232837#discussion_r1198976850
