From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.opencv: Fails to evaluate in nixpkgs-review with local evaluation
Date: Tue, 02 Sep 2025 19:40:29 +0000
Message-ID: <439496.c3246565705@nixpkgs.nixlore.dev>
In-Reply-To: <439496@nixpkgs.nixlore.dev>
References: <439496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439496#issuecomment-3246565705
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also investigate why CI did not catch this when the alias was introduced. Maybe eval checks need to `allowBroken`?
