From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Fri, 31 Oct 2025 10:20:27 +0000
Message-ID: <445206.c3472342506@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206#issuecomment-3472342506
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in earlier pinned versions

```nix
  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
    (allow iokit-open)
    (allow file-read* (subpath "/System/Library/Extensions"))
    (allow mach-lookup (global-name "com.apple.MTLCompilerService"))
  '';
```

is required in some packages to build and run tests on darwin (sandbox=true) but not needed anymore in `e6b6a695bbd4bf4857e73f9978876e25a166723f`

im leaving this here just in case
