From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 01:45:57 +0000
Message-ID: <479581.c3770663909@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3770663909
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the reply.

On my aarch64-darwin system, it seems to error out:

```
> nix shell github:kachick/dotfiles/cffc3e0db55b9a8a5bf39dfde598d2e4674a2e56#lima-full
do you want to allow configuration setting 'extra-substituters' to be set to 'https://kachick-dotfiles.cachix.org' (y/N)? n
do you want to permanently mark this value as untrusted (y/N)? n
warning: ignoring untrusted flake configuration setting 'extra-substituters'.
Pass '--accept-flake-config' to trust it
do you want to allow configuration setting 'extra-trusted-public-keys' to be set to 'kachick-dotfiles.cachix.org-1:XhiP3JOkqNFGludaN+/send30shcrn1UMDeRL9XttkI=' (y/N)? n
do you want to permanently mark this value as untrusted (y/N)? n
warning: ignoring untrusted flake configuration setting 'extra-trusted-public-keys'.
Pass '--accept-flake-config' to trust it
error: flake 'github:kachick/dotfiles/cffc3e0db55b9a8a5bf39dfde598d2e4674a2e56' does not provide attribute 'packages.aarch64-darwin.lima-full', 'legacyPackages.aarch64-darwin.lima-full' or 'lima-full'
```
