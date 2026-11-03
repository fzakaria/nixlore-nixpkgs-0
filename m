From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: 0.0.116 -> 0.1.7
Date: Tue, 03 Nov 2026 15:33:08 +0000
Message-ID: <569334.c6607980182@nixpkgs.nixlore.dev>
In-Reply-To: <569334@nixpkgs.nixlore.dev>
References: <569334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569334#issuecomment-6607980182
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed the failing tests:
   - add `openssh` and `writableTmpDirAsHomeHook` to `nativeCheckInputs` (some tests uses them)
   - Some fake-tool scripts in the tests call /bin/sleep and /bin/dd; those now point at coreutils.

https://github.com/Bad3r/nixpkgs/commit/747e99a1910f654d139fea4fe92b725d585338cd

feel free to copy/port.

edit:
bonus packaged the gateway 
https://github.com/Bad3r/nixpkgs/commit/a36c52e14dcefe4c4be94ed395a3d7f87d328d04

https://github.com/Bad3r/nixos/pull/724
