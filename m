From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: 5.4.9.0 -> 5.5.0.0
Date: Sat, 02 May 2026 19:02:31 +0000
Message-ID: <506438.c4364515070@nixpkgs.nixlore.dev>
In-Reply-To: <506438@nixpkgs.nixlore.dev>
References: <506438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506438#issuecomment-4364515070
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update commit
- `mainProgram` corrected
- `enableParallelBuilding` removed

Migration commit
- `strictDeps` and `__structuredAttrs` placed before `nativeBuildInputs`
- `pname` uses if statement
