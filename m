From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ludusavi: Darwin build fails due to unconditional wayland in postFixup libPath
Date: Thu, 21 May 2026 20:25:29 +0000
Message-ID: <521419.c4512479864@nixpkgs.nixlore.dev>
In-Reply-To: <521419@nixpkgs.nixlore.dev>
References: <521419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521419#issuecomment-4512479864
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `ludusavi` has no meta entry for platforms at all; it picks up the error from the `wayland` package, where Darwin is correctly listed as a "bad platform". That said, it can work with proper deps separation and (if needed) adding Darwin-specific install processes.
