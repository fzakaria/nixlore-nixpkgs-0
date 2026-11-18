From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 4.2 -> 4.3
Date: Wed, 18 Nov 2026 09:34:56 +0000
Message-ID: <557973.c6974613677@nixpkgs.nixlore.dev>
In-Reply-To: <557973@nixpkgs.nixlore.dev>
References: <557973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557973#issuecomment-6974613677
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update breaks build on loongarch64-linux. The fix seems to be https://github.com/Multicorewareinc/x265/commit/af35fda1b45bd575b713aef979eed9352e7be1ec and I'll test it before opening a PR.
