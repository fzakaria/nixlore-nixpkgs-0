From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 07:21:29 +0000
Message-ID: <524984.c4561664875@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#issuecomment-4561664875
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is only 1104 without `Cargo.lock`s, and all of those packages are basically just an output from `nix-init`. Sometimes I also added `passthru.runtimeDeps` from reading the source code and looking for any `RunCommand` usage

On that note, I think a helper function of sorts would be helpful here. It could reduce much of the boilerplate.

I don't think every plugin here needs its own file. I'm sure you could do something like the vscode extension marketplace builder where you just have the plugin URL and then the hash. Then you can add extra arguments for any edge cases (I see a few lock files)
