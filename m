From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 14 Sep 2025 15:10:41 +0000
Message-ID: <442066.c3289620626@nixpkgs.nixlore.dev>
In-Reply-To: <442066@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#issuecomment-3289620626
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push makes performance (`cpuTime`) of the "alias in arguments" check for `callPackage` much better.
- First try: https://github.com/NixOS/nixpkgs/actions/runs/17649616177
- Latest push: https://github.com/NixOS/nixpkgs/actions/runs/17712826853
