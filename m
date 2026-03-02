From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Mon, 02 Mar 2026 07:18:59 +0000
Message-ID: <486412.c3982586471@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3982586471
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to get version `7.1.0` to compile by forcefully switching the Go toolchain to 1.26.0, Wails wasn’t detecting it otherwise.

https://github.com/NixOS/nixpkgs/blob/069292a01abb88e268d8201738605a4e9d723bf3/pkgs/by-name/sp/spotiflac/package.nix#L48-L60
