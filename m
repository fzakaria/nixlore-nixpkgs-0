From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpr: 1.12.0 -> 1.13.0
Date: Mon, 17 Nov 2025 15:48:16 +0000
Message-ID: <462153.c3542567640@nixpkgs.nixlore.dev>
In-Reply-To: <462153@nixpkgs.nixlore.dev>
References: <462153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462153#issuecomment-3542567640
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir Thanks, good catch! I would propose keeping the libcpr naming and moving the nice parts of the cpr package into it.

Just in case, `pkg-config` is missed in libcpr, but `cpr` has it in deps. It is required for cross compilation.
