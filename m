From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 2.42.0 -> 2.43.0
Date: Wed, 24 Sep 2025 20:22:13 +0000
Message-ID: <445594.c3330576240@nixpkgs.nixlore.dev>
In-Reply-To: <445594@nixpkgs.nixlore.dev>
References: <445594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445594#issuecomment-3330576240
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on aarch64-linux for `Task 3 "Building image" failed: could not build: executing lifecycle: mkdir /homeless-shelter: permission denied`, do we need the `writableTmpDirAsHomeHook`?
