From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop-bin: 7.79.0 -> 7.80.0
Date: Mon, 24 Nov 2025 23:08:19 +0000
Message-ID: <463502.c3573088585@nixpkgs.nixlore.dev>
In-Reply-To: <463502@nixpkgs.nixlore.dev>
References: <463502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463502#issuecomment-3573088585
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for merging!

I think @r-ryantm is good enough for most cases. Annoyingly, it fails to open PRs in the case of `signal-desktop-bin`.

Also, there has been a `signal-desktop` package built from source (`x86_64-linux` and  `aarch64-linux` only) for some time now, and I would like to deprecate the binary packages once a solution for building `darwin` from source is found.
There is an issue if you would like more context on this: https://github.com/NixOS/nixpkgs/issues/436458.
