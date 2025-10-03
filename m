From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Fri, 03 Oct 2025 18:52:53 +0000
Message-ID: <443183.c3366853676@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3366853676
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @insipx welcome to nixpkgs!
> 
> Just one note before I merge this: please format the commit as `wasm-bindgen-cli_0_2_104: init at 0.2.104` and include the rationale as [discussed in this PR](https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3295990325) about why it's being added as a versioned package.
> 
> I'd also support using `wasm-bindgen` as the name for the most recent version of the tool, and having an alias for the previous versions of the tool in the repository, unless that would cause pitfalls for the users.
> 
> Having an alias for the "good name" is a little strange in nixpkgs. Generally the good name is the most recent, and is what packages which _could_ use the new version (most, ideally?) end up using.

I think the alias is strange too. I only randomly noticed it when I was searching the repo.
As you said, it would be better to keep the latest version as `wasm-bindgen-cli` and add the versioned packages only if they're needed. 
After a quick search I think these versions are used as a dependency in packages: `0.2.92, 0.2.93, 0.2.95, 0.2.99, 0.2.100`
Although they're not used consistently. Some packages have a .patch file that updates `wasm-bindgen` to a version that's available on nixpkgs. Maybe we can eventually remove most of the older versions.
