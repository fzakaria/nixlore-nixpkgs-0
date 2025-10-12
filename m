From: "redbeardymcgee" <redbeardymcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Sun, 12 Oct 2025 16:18:39 +0000
Message-ID: <433058.c3394805984@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3394805984
X-GitHub-Login: redbeardymcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is because the type of `global_prep_cmd` is not correct according to upstream. It should accept a list of submodule, I think. Looks like valid attributes are as demonstrated in this issue: `do`, `undo`, `elevated`.

Upstream docs [here](https://docs.lizardbyte.dev/projects/sunshine/latest/structconfig_1_1prep__cmd__t.html)
