From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Fri, 12 Sep 2025 05:17:19 +0000
Message-ID: <442049.c3283702749@nixpkgs.nixlore.dev>
In-Reply-To: <442049@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#issuecomment-3283702749
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also really be doing from-source builds and not fetching the wheel. So for example, using `fetchFromGitHub` or similar.

Can take a look here https://nixos.org/manual/nixpkgs/stable/#buildpythonapplication-function
