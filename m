From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Wed, 29 Oct 2025 18:13:54 +0000
Message-ID: <437251.c3462982460@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251#issuecomment-3462982460
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to be clear: I think the _ability_ to create new scopes is good and should be available. I'd actually like it to be controllable on a per-directory basis, perhaps by calling a `default.nix` if it exists.

But I want to design that feature as an _expansion_ to the previous API, and I don't think removing functionality from the API is a good way to start. I would like to merge this revert and then discuss how to add this functionality without breaking existing use-cases in a new issue/PR.
