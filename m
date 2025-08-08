From: "chordtoll" <chordtoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_binutils_2.44_=E2=86=92_2.45?=
Date: Fri, 08 Aug 2025 04:08:16 +0000
Message-ID: <431912.c3166497710@nixpkgs.nixlore.dev>
In-Reply-To: <431912@nixpkgs.nixlore.dev>
References: <431912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431912#issuecomment-3166497710
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs currently relies on the binutils-with-gold source distribution, and it looks like the binutils project is slowly dropping support for gold. For now, they're only publishing binutils-with-gold for even-numbered minor versions, so this upgrade might not be able to happen until 2.46 comes out.
