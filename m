From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: find virtiofsd for `mountType: virtiofs` on Linux
Date: Sat, 22 Aug 2026 15:13:30 +0000
Message-ID: <555286.c5381098532@nixpkgs.nixlore.dev>
In-Reply-To: <555286@nixpkgs.nixlore.dev>
References: <555286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555286#issuecomment-5381098532
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neglected to mention, regardless with my workaround or your fix, writes are broken:
```
donn@lima-default:/home/donn/Code/nixpkgs$ head README.md 
<p align="center">
  <a href="https://nixos.org">
    <picture>
      <source media="(prefers-color-scheme: light)" srcset="https://brand.nixos.org/logos/nixos-logo-rainbow-gradient-black-regular-horizontal-minimal.svg">
      <source media="(prefers-color-scheme: dark)" srcset="https://brand.nixos.org/logos/nixos-logo-rainbow-gradient-white-regular-horizontal-minimal.svg">
      <img src="https://brand.nixos.org/logos/nixos-logo-rainbow-gradient-black-regular-horizontal-minimal.svg" width="500px" alt="NixOS logo">
    </picture>
  </a>
</p>

donn@lima-default:/home/donn/Code/nixpkgs$ touch hi
touch: cannot touch 'hi': Invalid input
```
But I think that's a separate bug
