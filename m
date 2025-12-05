From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrpp: core dump during start
Date: Fri, 05 Dec 2025 14:20:42 +0000
Message-ID: <467610.c3617119398@nixpkgs.nixlore.dev>
In-Reply-To: <467610@nixpkgs.nixlore.dev>
References: <467610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467610#issuecomment-3617119398
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please attach here the generated config file? And in the meantime you can also try to remove `/home/julia/` from the paths. `@prefix@` will be replaced with the derivation directory at runtime, making it work (at least that was the intent). We got this issue intermittently when testing, but it was not reproducible consistently.
