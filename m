From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dealers-choice: init at 0.0.15
Date: Mon, 11 May 2026 03:39:49 +0000
Message-ID: <509887.r4260579781@nixpkgs.nixlore.dev>
In-Reply-To: <509887@nixpkgs.nixlore.dev>
References: <509887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509887#pullrequestreview-4260579781
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Your code looks good for the most part; I've left you just a few easy comments. 

However, I am a bit concerned that the package might be too young right now to meet the requirements for inclusion listed in [pkgs/README.md](https://github.com/NixOS/nixpkgs/tree/master/pkgs/README.md) -- specifically that the package should be mature, likely to be long-lasting, and have a reasonably wide userbase. I'm not sure that can be confidently said right now.

Do you think that the [Nix User Repository](https://github.com/nix-community/NUR) could be a better space for this for the time being? Alternatively, I see you have write access to upstream. Perhaps including a flake.nix could work well?
