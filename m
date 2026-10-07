From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: 2.3.0 -> 2.3.1
Date: Wed, 07 Oct 2026 11:49:34 +0000
Message-ID: <557554.r5441818233@nixpkgs.nixlore.dev>
In-Reply-To: <557554@nixpkgs.nixlore.dev>
References: <557554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557554#pullrequestreview-5441818233
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux (NixOS unstable), with the version and hash from this PR applied on top of current master (the branch itself is behind master, which has since changed the `substituteInPlace` line).

- Builds fine; same installed files as 2.3.0 apart from the library soname (4.16.1 → 4.17.1), and the `.thumbnailer` files point at the store path.
- Generated PNG and JPEG thumbnails from H.264/MP4, VP9/WebM and Matroska test clips at several sizes and seek positions: pixel-identical to 2.3.0.

Disclosure: the tests were scripted and run with Claude Code (claude-opus-5-5), which also drafted this comment; I reviewed the results.

Reviewed-by: jontxux <jontxux@users.noreply.github.com>
