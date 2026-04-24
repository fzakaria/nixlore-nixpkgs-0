From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 9.6.2 -> 9.7.1
Date: Fri, 24 Apr 2026 12:10:07 +0000
Message-ID: <513065.c4313021880@nixpkgs.nixlore.dev>
In-Reply-To: <513065@nixpkgs.nixlore.dev>
References: <513065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513065#issuecomment-4313021880
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohannesBarjak are you still using j? If so, can you try and see if `j` builds and runs for you with these changes? Should be able to try to build with `nix build github:sempiternal-aurora/nixpkgs/453ef6397b8d621122dda2c5e948ffe333b83d0e#j` and then you can run it with `result/bin/jconsole`. I've never used `j` before myself so I don't know if it actually runs.
