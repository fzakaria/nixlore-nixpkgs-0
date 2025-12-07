From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: update POSIX_C_SOURCE declaration to fix build on FreeBSD
Date: Sun, 07 Dec 2025 05:49:12 +0000
Message-ID: <468564.c3621646265@nixpkgs.nixlore.dev>
In-Reply-To: <468564@nixpkgs.nixlore.dev>
References: <468564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468564#issuecomment-3621646265
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but I just copied this replacement l char for char from
The FreeBSD-ports repo. Do you know how to find what the "ground truth" is for these sort of things so I can justify to upstream that this shouldn't be changed in FreeBSD?
