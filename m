From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 28 Feb 2026 09:46:48 +0000
Message-ID: <486412.c3976756738@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3976756738
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had no luck compiling it because `buildGoModule` uses go 1.25, while spotiflac requires version 1.26

You can pin it temporarily and use `buildGo126Module` for the build as `buildGoModule` isn't updated yet.
