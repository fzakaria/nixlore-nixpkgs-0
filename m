From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghdl: 5.1.1 -> 6.0.0, fix gcc build, various fixes
Date: Mon, 13 Apr 2026 03:21:30 +0000
Message-ID: <509436.c4233527286@nixpkgs.nixlore.dev>
In-Reply-To: <509436@nixpkgs.nixlore.dev>
References: <509436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509436#issuecomment-4233527286
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft because ghdl-gcc and ghdl-llvm fail to run/analyze anything in certain environments. Likely related to #113401. Will fix, I think I just need to change the arguments to the wrappers.
