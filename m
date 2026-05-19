From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hytale-launcher: init
Date: Tue, 19 May 2026 22:08:36 +0000
Message-ID: <514526.c4492461235@nixpkgs.nixlore.dev>
In-Reply-To: <514526@nixpkgs.nixlore.dev>
References: <514526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514526#issuecomment-4492461235
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will take a look at this PR when I will have time.
I do have a MacBook, so maybe I could look into the darwin support.
What I find interesting is, that there is a hytale cask for homebrew: <https://formulae.brew.sh/cask/hytale>.
If I understand the JSON of that cask correctly, it is downloading the `.dmg` installer and then putting the app into the applications folder.
I wonder if nix could just do the same and I wonder how the previous darwin implementation works - I did not have time to take a look yet.

I am okay with staying a maintainer for this package, hoping that in the future there's going to be a different solution than the flatpak, but maybe that is just wishful thinking ^^'
