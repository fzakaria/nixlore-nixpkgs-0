From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 14:10:34 +0000
Message-ID: <433057.c3179517173@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3179517173
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (although yes, I agree, the difference between "full" and "some" is not clearly communicated anywhere, still)

I briefly wished to be able to automatically list all "fully supported" nix versions in the error message in `default.nix`, aka those available in the current Nixpkgs. But that doesn't work... I'd need to evaluate Nixpkgs to even get to the list :/
