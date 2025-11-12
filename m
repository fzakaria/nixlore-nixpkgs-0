From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Nim Programing Language
Date: Wed, 12 Nov 2025 13:57:24 +0000
Message-ID: <460877.c3522078892@nixpkgs.nixlore.dev>
In-Reply-To: <460877@nixpkgs.nixlore.dev>
References: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877#issuecomment-3522078892
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Eveeifyeve](https://github.com/Eveeifyeve) Absolutely!
> 
> Regarding `nim_lk`, I use a separate out-of-tree tool that I'm happy to add to `nixpkgs` called [nim-nix-lock](https://github.com/daylinmorgan/nnl?rgh-link-date=2025-11-12T13%3A34%3A52.000Z). It either generates the `lock.json` from an existing `nimble.lock` or if one does not exist it runs `nimble setup` in a temporary environment to first generate a `nimble.lock` and then convert that to a `lock.json`.
> 
> [@eclairevoyant](https://github.com/eclairevoyant), Is there an existing issue (or reproducible example) for what you are describing? I can test it with `nnl`.
> 
> I have a separate project, [nim2nix](https://github.com/daylinmorgan/nim2nix?rgh-link-date=2025-11-12T13%3A34%3A52.000Z) that has builders for `nimble` and `atlas` based packages, that offloads the fetching to `nimble` or `atlas` and uses a FOD.

It would be best to do something what dotnet does with nuget but for nimble, what are your thoughts?
