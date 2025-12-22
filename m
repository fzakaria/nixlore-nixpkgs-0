From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickemu: 4.9.7 -> 4.9.7-unstable-2025-12-10
Date: Mon, 22 Dec 2025 21:58:43 +0000
Message-ID: <470750.c3684311645@nixpkgs.nixlore.dev>
In-Reply-To: <470750@nixpkgs.nixlore.dev>
References: <470750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470750#issuecomment-3684311645
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replicated your patch with:

```nix
pkgs.quickemu.overrideAttrs {
  version = "4.9.7-unstable-2025-12-10";
  src = fetchFromGitHub {
    owner = "quickemu-project";
    repo = "quickemu";
    rev = "402ce974515b3c409c8648a1ac5ec6b48ee6c835";
    hash = "sha256-3NEupBOOeZLgd6lYmiLGN1ngDRH98g7JgALac3mXMKk=";
  };
  patches= [];
}
```

I can confirm this works! Thanks!
