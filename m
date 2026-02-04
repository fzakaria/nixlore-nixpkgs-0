From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: raise exceptions in --debug mode
Date: Wed, 04 Feb 2026 22:24:43 +0000
Message-ID: <487059.c3850050552@nixpkgs.nixlore.dev>
In-Reply-To: <487059@nixpkgs.nixlore.dev>
References: <487059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487059#issuecomment-3850050552
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just remembered why the code is like this, it is because we need to preserve the exit code of the called process.
