From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 20:13:27 +0000
Message-ID: <590951.c7049575584@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7049575584
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like with those flags vpopcntq exists somewhere in the binary, though I'm going to assume it's from simde

vpopcntq is another instruction, from AVX512. It’s certainly behind a runtime check.

(SIMDE also handle it, thought it won’t really make sense for SIMDE to handle it if runtime checks are done.)
