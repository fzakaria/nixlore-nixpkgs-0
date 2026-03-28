From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: fix cross build by using correct python intepreter
Date: Sat, 28 Mar 2026 05:27:32 +0000
Message-ID: <504290.c4147209042@nixpkgs.nixlore.dev>
In-Reply-To: <504290@nixpkgs.nixlore.dev>
References: <504290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504290#issuecomment-4147209042
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes no rebuilds, which is as expected. However, the `pkgsCross.aarch64-multiplatform.z3` now builds properly
