From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDenoPackage: add first custom fetcher script
Date: Mon, 20 Oct 2025 15:30:08 +0000
Message-ID: <442056.c3422600555@nixpkgs.nixlore.dev>
In-Reply-To: <442056@nixpkgs.nixlore.dev>
References: <442056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442056#issuecomment-3422600555
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki did not approve of the way I split the big PR up into parts. 

Instead I will make another PR which contains:
- the documentation for maintainers
- the whole fetcher
- the spec tests for the fetcher scripts
- the nix wrapper `fetchDenoDeps` for the fetcher

and later a second PR which contains:
- the `buildDenoPackage` nix wrapper
- the e2e tests for `buildDenoPackage`
- the end-user documentation
