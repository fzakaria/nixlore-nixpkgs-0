From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: turn off executable stack
Date: Sat, 17 Oct 2026 22:40:42 +0000
Message-ID: <497678.c6242467502@nixpkgs.nixlore.dev>
In-Reply-To: <497678@nixpkgs.nixlore.dev>
References: <497678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497678#issuecomment-6242467502
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI: Since the relevant tcl tests in sqlite (which would use `pthread_exit` and then crash) are currently disabled on master (see https://github.com/NixOS/nixpkgs/issues/495182#issuecomment-5640471464), a successful build of sqlite does not proof or disproof the effectiveness of this PR.
