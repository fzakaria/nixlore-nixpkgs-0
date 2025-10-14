From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix cmake builds #445447
Date: Tue, 14 Oct 2025 08:54:31 +0000
Message-ID: <451892.r3334577562@nixpkgs.nixlore.dev>
In-Reply-To: <451892@nixpkgs.nixlore.dev>
References: <451892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451892#pullrequestreview-3334577562
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should prefer patches, see also https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679.

CLI flag will silently do potentially unexpected things once upstream updates their cmake things, while patches will hard-fail at build time. This means patches won't be forgotten and will eventually be removed.
