From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Tue, 09 Jun 2026 12:21:53 +0000
Message-ID: <529907.r4458442015@nixpkgs.nixlore.dev>
In-Reply-To: <529907@nixpkgs.nixlore.dev>
References: <529907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529907#pullrequestreview-4458442015
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're a saint. 

Just double checking what happens now if no cabal files exist? Does stat give a better error message or does it just silently succeed?
