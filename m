From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: copy patched source and always remove library config
Date: Sat, 13 Dec 2025 03:22:32 +0000
Message-ID: <470259.c3648839606@nixpkgs.nixlore.dev>
In-Reply-To: <470259@nixpkgs.nixlore.dev>
References: <470259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470259#issuecomment-3648839606
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw this, so will do some more digging later:

```
𑁱 nix log /nix/store/1h4mz8inbgfqyv7bkh42x7l0ijy3bzg0-mime-1.6.0.drv
Running phase: unpackPhase
unpacking source archive /nix/store/zh2aa7nibg6aidpsvdj7373n9g4ivcby-mime-1.6.0
source root is mime-1.6.0
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mkdir: cannot create directory ‘config’: File exists
```
