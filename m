From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Wed, 30 Jul 2025 12:16:49 +0000
Message-ID: <428306.c3136034818@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3136034818
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it supposed to be unusable with libstdc++, or is this a bug that should be reported/fixed?

Looks like this issue is caused by mlir. I tried to build MLIR using gcc and it failed. See log for details.
[mlir_gcc_build.log](https://github.com/user-attachments/files/21509451/mlir_gcc_build.log)
[flang_mlir_gcc_build.log](https://github.com/user-attachments/files/21509452/flang_mlir_gcc_build.log)
[flang_gcc_build.log](https://github.com/user-attachments/files/21509453/flang_gcc_build.log)
