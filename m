From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: fix build on darwin
Date: Mon, 06 Jul 2026 19:49:40 +0000
Message-ID: <539058.c4896989384@nixpkgs.nixlore.dev>
In-Reply-To: <539058@nixpkgs.nixlore.dev>
References: <539058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539058#issuecomment-4896989384
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The problematic commit can't be reverted cleanly with `fetchpatch`, hence the `substituteInPlace`.)
