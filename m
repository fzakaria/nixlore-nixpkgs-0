From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Sun, 02 Aug 2026 16:25:52 +0000
Message-ID: <534611.rc3699704144@nixpkgs.nixlore.dev>
In-Reply-To: <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev> <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#discussion_r3699704144
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix

Why remove tests.version? Although the version info is now getting injected at build time (so shouldn't drift), I think this is still valuable:

* It gets to run the program as a small smoke test.
* If the interface to the build time version info injection changes, it'll get caught.
