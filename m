From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.osenv: init at 1.1.2
Date: Thu, 21 May 2026 13:26:18 +0000
Message-ID: <522382.c4508707471@nixpkgs.nixlore.dev>
In-Reply-To: <522382@nixpkgs.nixlore.dev>
References: <522382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522382#issuecomment-4508707471
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @mrcjkb .

But I was curious also why going to such an extent to modify the process env: it doesn't seem something interesting to do, which might be why you can't find such functions. You can modify the globals via _G, or set an env for a thread via jobstart/uv_spawn
