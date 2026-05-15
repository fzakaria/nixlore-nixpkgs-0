From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: SIGILL on x86_64
Date: Fri, 15 May 2026 22:04:10 +0000
Message-ID: <520396.c4464108985@nixpkgs.nixlore.dev>
In-Reply-To: <520396@nixpkgs.nixlore.dev>
References: <520396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520396#issuecomment-4464108985
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a C/C++ compiler in your $PATH? I can reproduce the "unknown" identifications (but not the SIGILL) if I don't have one in my PATH, but when I add GCC it succeeds for me.
