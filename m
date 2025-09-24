From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuna-profiler: init at 0.5.11
Date: Wed, 24 Sep 2025 12:51:51 +0000
Message-ID: <445755.c3328270515@nixpkgs.nixlore.dev>
In-Reply-To: <445755@nixpkgs.nixlore.dev>
References: <445755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445755#issuecomment-3328270515
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this ever used as `import tuna`? If not, it shouldn't be in `python3Packages`.

Indeed, it’s not supposed to be imported in an interactive python session. Should this then go to somewhere else? `snakeviz` is the same but is part of the python3Packages set.
