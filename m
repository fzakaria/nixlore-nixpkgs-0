From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: patchelf-rpm (`(import pkgs/build-support/vm/test.nix).buildPatchelfRPM`)
Date: Mon, 15 Dec 2025 13:01:36 +0000
Message-ID: <470002.c3655516372@nixpkgs.nixlore.dev>
In-Reply-To: <470002@nixpkgs.nixlore.dev>
References: <470002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470002#issuecomment-3655516372
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was probably broken by 8b03b63301ca4df73704e19645e0a58c90b0bb12.  If this is important to you, I suggest adding some non-EOL Fedora and updating the test to use it.
