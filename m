From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add assertion preventing DynamicUser and user at the same time
Date: Wed, 18 Feb 2026 22:27:47 +0000
Message-ID: <491875.c3923541465@nixpkgs.nixlore.dev>
In-Reply-To: <491875@nixpkgs.nixlore.dev>
References: <491875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491875#issuecomment-3923541465
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont know if this assertion is needed. iirc the documented behaviour of DynamicUser is that it disables if User points to an existing user.

This turned out to be broken but that was recently fixed https://github.com/systemd/systemd/issues/40228
