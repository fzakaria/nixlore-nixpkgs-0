From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo: drop
Date: Tue, 31 Mar 2026 02:50:42 +0000
Message-ID: <504223.c4159489877@nixpkgs.nixlore.dev>
In-Reply-To: <504223@nixpkgs.nixlore.dev>
References: <504223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504223#issuecomment-4159489877
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged it [in my own flake](https://github.com/UlyssesZh/ulypkgs/blob/master/pkgs/katawa-shoujo/default.nix) if you would like to check it out. It uses latest Python 2 and latest Ren'Py 7, which are also insecure, but much better than the bundled ancient versions. None of the binary native codes from the source is in the final derivation, but only the bytecodes are executed by my packaged Ren'Py 7.
