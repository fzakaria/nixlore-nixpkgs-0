From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix cygwin build
Date: Fri, 02 Jan 2026 20:11:40 +0000
Message-ID: <476295.c3706151259@nixpkgs.nixlore.dev>
In-Reply-To: <476295@nixpkgs.nixlore.dev>
References: <476295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476295#issuecomment-3706151259
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change is only actually required for cross-builds, because cygwin itself has its magical .exe suffix handling, so omitting the suffix still works there.

Yeah, I figured as much! I was initially confused about why this was necessary given the magic .exe handling, but I could well believe the extension needs to be included when the symlink is being created in a non-Cygwin environment.
