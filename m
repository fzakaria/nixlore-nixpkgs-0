From: "just-written" <just-written@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add marktext tkaixiang
Date: Sat, 07 Feb 2026 02:18:33 +0000
Message-ID: <484102.c3863360836@nixpkgs.nixlore.dev>
In-Reply-To: <484102@nixpkgs.nixlore.dev>
References: <484102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484102#issuecomment-3863360836
X-GitHub-Login: just-written
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the wait, I've been busy.

The license was a mistake from an old package.nix I copied. I updated the package to build from source.

Also in building the project from source, I've noticed a few problems that I'm not sure about. For context, I don't use npm and so I'm not sure how severe this is, but there were several reported security vulnerabilities when regenerating the package-lock.json file: 7 moderate and 2 severe. I've also noticed several bugs in how the code operates (when I installed it on other machines, so it's not my package.nix).

I'm fine using and maintaining this software myself, but at this point I kind of doubt that this would or even should be accepted.
