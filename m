From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 11 May 2026 12:13:31 +0000
Message-ID: <513348.c4420565328@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4420565328
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:
- https://github.com/NixOS/nixpkgs/pull/514839 was merged in `staging`, this should eventually hit the `*-unstable` branches and mitigate the issue for now
- The fix above was also pulled in the last `staging-next` before 26.05: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4420481095. Right now the patch is gated under `stdenv.isLinux` to not interrupt the `staging-next` rebuilds, but it will eventually be pulled for `darwin` too: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4420535947
- Work will continue in https://github.com/NixOS/nixpkgs/pull/514498 after the 26.05 release, so we can have a proper upstream fix. I don't really have the bandwidth to work on it right now, but I think either @afh or @rhelmot can finish the work
