From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Wed, 20 May 2026 18:59:47 +0000
Message-ID: <522003.c4501673461@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4501673461
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why the tarball test failed

       >
       >        … while evaluating attribute 'packages'
       >          at /nix/store/rhnvgcbqwx29iab44cllgg7xsilwmq2h-source/pkgs/top-level/packages-info.nix:56:3:
       >            55|   version = "2";
       >            56|   packages = lib.listToAttrs (generateInfo [ ] (lib.recurseIntoAttrs pkgs));
       >              |   ^
       >            57| }
       >
       >        … while evaluating package set attribute path 'vimPlugins'
       >
       >        … while evaluating package set attribute path 'vimPlugins.vim-extradite'
       >
       >        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
       >
       >        error: stack overflow; max-call-depth exceeded
       >        at /nix/store/rhnvgcbqwx29iab44cllgg7xsilwmq2h-source/pkgs/stdenv/generic/default.nix:157:10:
       >           156|       }
       >           157|       // lib.optionalAttrs buildPlatform.isDarwin {
       >              |          ^
       >           158|         __sandboxProfile = stdenvSandboxProfile;
       > build times:
       > user time for the shell             0m0.000s
       > system time for the shell           0m0.000s
       > user time for all child processes   0m0.000s
       > system time for all child processes 0m0.000s
