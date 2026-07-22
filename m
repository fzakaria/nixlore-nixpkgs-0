From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] practrand: init at 0.96
Date: Wed, 22 Jul 2026 11:11:37 +0000
Message-ID: <544318.c5045091561@nixpkgs.nixlore.dev>
In-Reply-To: <544318@nixpkgs.nixlore.dev>
References: <544318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544318#issuecomment-5045091561
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I agree! I've added a `programPrefix` argument defaulting to `PractRand-`, similarly to `pkgs.topcom`. The installed executables are now `PractRand-RNG_test`, `PractRand-RNG_benchmark`, and `PractRand-RNG_output`.
