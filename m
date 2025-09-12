From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windmill: 1.474.0 -> 1.542.1
Date: Fri, 12 Sep 2025 13:14:23 +0000
Message-ID: <442084.c3285255919@nixpkgs.nixlore.dev>
In-Reply-To: <442084@nixpkgs.nixlore.dev>
References: <442084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442084#issuecomment-3285255919
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff looks good What about making the postgresql related changes as well to make sure nothing breaks ?

It _is_ currently broken for nixos configurations tracking unstable. There is no test that would have signaled a problem with the module.

Created another PR with required + other changes to the module. I wasn't sure if you wanted to process all changes through this single PR or not.
https://github.com/NixOS/nixpkgs/pull/442367
