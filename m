From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rclone: fails to build on darwin
Date: Tue, 26 May 2026 05:57:47 +0000
Message-ID: <524220.c4540790445@nixpkgs.nixlore.dev>
In-Reply-To: <524220@nixpkgs.nixlore.dev>
References: <524220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524220#issuecomment-4540790445
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened a fix in #524323.

#521729 removed the Darwin `macfuse-stubs` build path while moving
non-Darwin `cmount` builds to `fuse3`; the PR restores `macfuse-stubs`
only on Darwin.
