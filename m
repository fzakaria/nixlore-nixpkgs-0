From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsd: add protobufc to nativeBuildInputs
Date: Tue, 08 Dec 2026 16:40:57 +0000
Message-ID: <599482.c7523859162@nixpkgs.nixlore.dev>
In-Reply-To: <599482@nixpkgs.nixlore.dev>
References: <599482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599482#issuecomment-7523859162
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208164057.r9Dm73u-wLCMZ6yvlBCdqj0ouVi5Kx4UyFuw2MyZTYY@z>

No clue why this isn't happening on `x86_64` but I believe `nativeBuildInputs` is the right place for it, since it's a binary called during build phase. cc @ruuda
