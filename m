From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish on darwin
Date: Fri, 14 Nov 2025 04:21:24 +0000
Message-ID: <461406.c3530771060@nixpkgs.nixlore.dev>
In-Reply-To: <461406@nixpkgs.nixlore.dev>
References: <461406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461406#issuecomment-3530771060
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the same  `pexpect` failures earlier. I even bisected the staging-next merge but ended up on a merge from staging-next to staging. We're setting up a python env with pexpect for the checks, but something still isn't connecting.

I'm not opposed to disabling the checks to unbreak this.
