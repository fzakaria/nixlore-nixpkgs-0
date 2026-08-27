From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: files duplicated between `node_modules` and `node_modules.asar.unpacked`
Date: Thu, 27 Aug 2026 00:21:32 +0000
Message-ID: <547856.c5432686268@nixpkgs.nixlore.dev>
In-Reply-To: <547856@nixpkgs.nixlore.dev>
References: <547856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547856#issuecomment-5432686268
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed in: https://github.com/NixOS/nixpkgs/pull/556867

Idk if this is the best way to do it, but seems to be some weird residue from the asar util. I couldn't find a way to disable this, if anyone knows please lmk or open a PR, thx.
