From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbkdf2-password-hash: init at 0-unstable-2024-03-21
Date: Sat, 16 May 2026 21:03:57 +0000
Message-ID: <519567.r4304256000@nixpkgs.nixlore.dev>
In-Reply-To: <519567@nixpkgs.nixlore.dev>
References: <519567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519567#pullrequestreview-4304256000
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The thing itself builds on x86_64-linux and aarch64-linux, runs on x86_64-linux.
The code is like 20 lines of rust relying on a crate for actual functioanlity.
Imo this looks a lot like upstream abandonware, but i also see he need for a dead simple password hash creator binary that works offline, so i am fine with this.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
