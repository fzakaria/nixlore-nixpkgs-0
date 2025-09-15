From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-parser: use full path for `aa-status`
Date: Mon, 15 Sep 2025 19:27:50 +0000
Message-ID: <443208.r3225987537@nixpkgs.nixlore.dev>
In-Reply-To: <443208@nixpkgs.nixlore.dev>
References: <443208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443208#pullrequestreview-3225987537
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There is more in here that might require `$PATH` fixes (i see a reliance on at least grep, systemd, gnused, and coreutils), that likely requires a `wrapProgram` and `lib.makeBinPath`. Feel free to poke at the other broken paths here to fix it for good, but this is a little better than it was. Thank you :)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
