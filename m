From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Fri, 26 Sep 2025 15:15:19 +0000
Message-ID: <446346.c3339122244@nixpkgs.nixlore.dev>
In-Reply-To: <446346@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#issuecomment-3339122244
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also the nixpkgs-vet issue.

This is because this PR adds a new top-level attribute to all-packages.nix, but I don't see how we can avoid that without restructuring how JDKs are built in nixpkgs.

For the aarch64 build failure, we probably need something like https://github.com/NixOS/nixpkgs/pull/397129/commits/e527d18630173a7c54af821b2fe9ed315bd938e0 (and maybe figure out why this isn't included by default?)
