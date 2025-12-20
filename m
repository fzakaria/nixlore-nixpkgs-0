From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sat, 20 Dec 2025 20:34:58 +0000
Message-ID: <472278.c3678095582@nixpkgs.nixlore.dev>
In-Reply-To: <472278@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#issuecomment-3678095582
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get the build to be successful if I do the following:

```nix
  checkFlags = [
    "--skip=e2e::"  ];
  cargoTestFlags = [ "--lib" "--bins" ];
```

After doing some research, it might be worth me reporting the errors, specifically with rust, with the import paths. If anyone else has suggestions, I am all ears!
