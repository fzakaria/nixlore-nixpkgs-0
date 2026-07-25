From: "vavakado" <vavakado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nqp,rakudo, moarvm}: 2026.02 -> 2026.07, zef: 1.0.0 -> 1.1.3
Date: Sat, 25 Jul 2026 00:13:42 +0000
Message-ID: <533924.c5075766586@nixpkgs.nixlore.dev>
In-Reply-To: <533924@nixpkgs.nixlore.dev>
References: <533924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533924#issuecomment-5075766586
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

         > ===SORRY!=== Error while compiling /nix/build/nix-8957-818475720/source/./bin/zef
         > ===SORRY!=== Error while compiling /nix/build/nix-8957-818475720/source/lib/Zef/CLI.rakumod (Zef::CLI)
         > ===SORRY!=== Error while compiling /nix/build/nix-8957-818475720/source/lib/Zef/Client.rakumod (Zef::Client)
         > ===SORRY!=== Error while compiling /nix/build/nix-8957-818475720/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem)
         > An exception X::Comp::AdHoc occurred while evaluating a BEGIN:
         > Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
         > at /nix/build/nix-8957-818475720/source/lib/Zef/Utils/FileSystem.rakumod (Zef::Utils::FileSystem):177
         > Exception details:
         >   ===SORRY!=== Error while compiling:
         >   Failed to open file /System/Library/CoreServices/Setup Assistant.app/Contents/Resources/en.lproj/OSXSoftwareLicense.html: Operation not permitted
         >   at line
         >
         > at /nix/build/nix-8957-818475720/source/lib/Zef/Client.rakumod (Zef::Client):7
         >
         > at /nix/build/nix-8957-818475720/source/lib/Zef/CLI.rakumod (Zef::CLI):3
         >
         > at /nix/build/nix-8957-818475720/source/./bin/zef:3

Hmm.... I don't know what could be causing an issue here, nor can I find any references to it on the zef GitHub repo
