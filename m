From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nodejs: fix cross-compilation
Date: Mon, 27 Jul 2026 09:24:24 +0000
Message-ID: <546221.c5089596415@nixpkgs.nixlore.dev>
In-Reply-To: <546221@nixpkgs.nixlore.dev>
References: <546221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546221#issuecomment-5089596415
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened manually since the backport label wasn't applied after #546154 was merged.

`release-26.05` still has `python.interpreter` on that line, and the report in #543641 was against `nixos-26.05`, so it seemed worth having. Close this if you'd rather not carry it in 26.05.
