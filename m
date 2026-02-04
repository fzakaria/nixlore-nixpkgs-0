From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Wed, 04 Feb 2026 21:44:11 +0000
Message-ID: <486972.c3849900221@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3849900221
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Thanks for the review! Would using `npmHooks.npmBuildScript` still work with `pnpm`? I can't find much in the way of prior art, but it seems like you can't have `npmBuildScript` use `pnpm` instead.
