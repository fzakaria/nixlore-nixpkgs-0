From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 27 Oct 2026 10:38:28 +0000
Message-ID: <535735.c6439784260@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-6439784260
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think ignoring this performance optimization for suid binaries can be seen as a good thing!

...especially in times where the most common suid thing on all systems has an easy-to-use replacement (run0).
