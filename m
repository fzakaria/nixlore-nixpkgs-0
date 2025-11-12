From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Nim Programing Language
Date: Wed, 12 Nov 2025 13:34:52 +0000
Message-ID: <460877.c3521976985@nixpkgs.nixlore.dev>
In-Reply-To: <460877@nixpkgs.nixlore.dev>
References: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877#issuecomment-3521976985
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve Absolutely! 

Regarding  `nim_lk`, I use a separate out-of-tree tool that I'm happy to add to `nixpkgs` called [nim-nix-lock](https://github.com/daylinmorgan/nnl). It either generates the `lock.json` from an existing `nimble.lock` or if one does not exist it runs `nimble setup` in a temporary environment to first generate a `nimble.lock` and then convert that to a `lock.json`.

@eclairevoyant, Is there an existing issue (or reproducible example) for what you are describing? I can test it with `nnl`. 

I have a separate project, [nim2nix](https://github.com/daylinmorgan/nim2nix) that has builders for `nimble` and `atlas` based packages, that offloads the fetching to `nimble` or `atlas` and uses a FOD.
