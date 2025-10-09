From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix_2_29: drop
Date: Thu, 09 Oct 2025 19:34:01 +0000
Message-ID: <445335.c3387241931@nixpkgs.nixlore.dev>
In-Reply-To: <445335@nixpkgs.nixlore.dev>
References: <445335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445335#issuecomment-3387241931
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra still needs to be fixed:

```
       >          7648|   hydra = callPackage ../by-name/hy/hydra/package.nix { nix = nixVersions.nix_2_29; };
```
