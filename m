From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: extract $phases definition and add printPhases function
Date: Thu, 11 Sep 2025 05:30:58 +0000
Message-ID: <441897.c3277881520@nixpkgs.nixlore.dev>
In-Reply-To: <441897@nixpkgs.nixlore.dev>
References: <441897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441897#issuecomment-3277881520
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how it looks:

```
❯ nix develop .#hello
warning: Git tree '/Users/dwt/Code/Projekte/nix/nixpkgs' is dirty

~/C/P/n/nixpkgs ❄️ 🧪 hello-2.12.2-env  🌱 extract-print-phases-helper $
❯ printPhases
unpackPhase
patchPhase
updateAutotoolsGnuConfigScriptsPhase
configurePhase
buildPhase
checkPhase
installPhase
fixupPhase
installCheckPhase
distPhase
```
