From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Thu, 02 Apr 2026 13:50:05 +0000
Message-ID: <496647.c4178037506@nixpkgs.nixlore.dev>
In-Reply-To: <496647@nixpkgs.nixlore.dev>
References: <496647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496647#issuecomment-4178037506
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another update. I fixed the version issue as surfer was overwriting the version in the build steps, not the patch steps. On another note I moved the branding assets to `assets.nix` (I hope CI wont' complain) to make the build a bit more readable.
