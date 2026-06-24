From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] openblas: disable checks on i686-linux
Date: Wed, 24 Jun 2026 12:39:23 +0000
Message-ID: <534770.c4789365739@nixpkgs.nixlore.dev>
In-Reply-To: <534770@nixpkgs.nixlore.dev>
References: <534770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534770#issuecomment-4789365739
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'ma go ahead and merge this to unbreak stable.

This only "fixes" the symptom insofar as to allow the package to build but I don't think it's actually used for 32bit pipewire? Feel free to revert when the actual root cause is found.
