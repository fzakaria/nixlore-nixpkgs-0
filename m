From: "Leka1B" <Leka1B@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] helium: init at 0.5.7
Date: Sat, 01 Nov 2025 20:13:03 +0000
Message-ID: <450560.c3476757890@nixpkgs.nixlore.dev>
In-Reply-To: <450560@nixpkgs.nixlore.dev>
References: <450560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450560#issuecomment-3476757890
X-GitHub-Login: Leka1B
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the main PR failure:
```
Attribute `pkgs.helium` is a new top-level package using `pkgs.callPackage ./pkgs/applications/networking/browsers/chromium { /* ... */ }`.
  Please define it in pkgs/by-name/he/helium/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
```

But the package seems to be defined as a variant. Should it be separated?
