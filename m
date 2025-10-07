From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-unwrapped: 1.0.0.84 -> 1.0.0.85
Date: Tue, 07 Oct 2025 11:12:52 +0000
Message-ID: <449463.c3376423473@nixpkgs.nixlore.dev>
In-Reply-To: <449463@nixpkgs.nixlore.dev>
References: <449463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449463#issuecomment-3376423473
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rimsort` is non-free and wasn't buildable before this commit, due to a transitive dependency `todds` failing to build. The same also occurs on Hydra:

https://hydra.nixos.org/build/308932540
