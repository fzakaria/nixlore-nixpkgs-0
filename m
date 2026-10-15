From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetuml: crash on startup
Date: Thu, 15 Oct 2026 15:01:14 +0000
Message-ID: <573956.c6195193622@nixpkgs.nixlore.dev>
In-Reply-To: <573956@nixpkgs.nixlore.dev>
References: <573956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573956#issuecomment-6195193622
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I tried to replace the `jdk` dependency with `jdk25` but now it is failing to compile jdk with the `jdkWithFX = pkgs.jdk25.override {enableJavaFX = true;};` option
