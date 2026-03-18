From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siomon: init at 0.2.2
Date: Wed, 18 Mar 2026 14:55:37 +0000
Message-ID: <501034.r3968464389@nixpkgs.nixlore.dev>
In-Reply-To: <501034@nixpkgs.nixlore.dev>
References: <501034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501034#pullrequestreview-3968464389
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As previously noted, LGTM!

Suggestion: I did come to think of something, and I apologise for not coming up with it sooner and saving you time. I realised that since `sio --version` is a valid command, this package could use `versionCheckHook` as a kind of a smoke test for builds, as in whether they provide a functioning binary in the expected version. Documentation for it is available [here](https://aux-docs.pyrox.pages.gay/Nixpkgs/Hooks/versionCheckHook.section/) and a sample implementation [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/tm/tmc-cli/package.nix).
