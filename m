From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash-clipboard: fix build with system libraries
Date: Mon, 09 Nov 2026 15:43:06 +0000
Message-ID: <585497.c6744274076@nixpkgs.nixlore.dev>
In-Reply-To: <585497@nixpkgs.nixlore.dev>
References: <585497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585497#issuecomment-6744274076
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW next time I would recommend adding pkg-config to nativebuildinput, as without it it's relying upon some internal machinery that's a bit fragile.
