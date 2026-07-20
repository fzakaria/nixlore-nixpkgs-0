From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 1.5.3 -> 1.5.4
Date: Mon, 20 Jul 2026 10:12:36 +0000
Message-ID: <534641.c5021111239@nixpkgs.nixlore.dev>
In-Reply-To: <534641@nixpkgs.nixlore.dev>
References: <534641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534641#issuecomment-5021111239
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux the tests became very verbose, so the log size would be ~274 MiB (!) which gets rejected by Hydra, so as a result we have no binaries either.  The two other platforms don't seem to suffer from that (less than 0.3 MiB logs).
