From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.3 -> 1.2026.6, build from source
Date: Sun, 02 Aug 2026 16:27:18 +0000
Message-ID: <534611.rc3699709241@nixpkgs.nixlore.dev>
In-Reply-To: <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
References: <534611@nixpkgs.nixlore.dev> <534611.patch.6aa7ffd9fc8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534611#discussion_r3699709241
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix

Is it really binaryBytecode anymore? I haven't read the definitions of those attributes, but my intuition says this commit changes the package from sourceTypes.fromSourcebinaryByteCode to sourceTypes.fromSource?
