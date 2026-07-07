From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazelisk: Started packaging sha256sum
Date: Tue, 07 Jul 2026 16:31:03 +0000
Message-ID: <539320.c4906060446@nixpkgs.nixlore.dev>
In-Reply-To: <539320@nixpkgs.nixlore.dev>
References: <539320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539320#issuecomment-4906060446
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frankly `sha256sum` is a part of the POSIX standard so conflicts are expected. Since the commands are basically the same (with an asterisk) I don't think it matters too much. A rename would probably confuse more people than do good. The binaries don't clash on my end but I'd also be fine with removing it altogether to avoid such problems.
