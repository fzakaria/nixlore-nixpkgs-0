From: "Ev357" <Ev357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth: broken by unrelated commit
Date: Thu, 21 May 2026 17:52:49 +0000
Message-ID: <521528.c4511029807@nixpkgs.nixlore.dev>
In-Reply-To: <521528@nixpkgs.nixlore.dev>
References: <521528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521528#issuecomment-4511029807
X-GitHub-Login: Ev357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an [NUR](https://github.com/nix-community/NUR/) package with the patched kernel, and it's on cachix if anyone wants, its compiled againts `linuxPackages_latest`.

```nix
boot = {
  kernelPackages = pkgs.nur.repos.Ev357.linux-patched;
};
```

https://app.cachix.org/cache/ev357

https://github.com/Ev357/nur-packages/blob/main/pkgs/linux-patched/default.nix

I'ts gonna stay there until the issue is fixed.
