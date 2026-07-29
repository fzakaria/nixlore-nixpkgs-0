From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: don't build with sanitizer on
Date: Wed, 29 Jul 2026 09:20:06 +0000
Message-ID: <546987.c5115659045@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987#issuecomment-5115659045
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to build locally with debug symbols, it's disabled because the debug symbols are massive and exceed Hydra's output limit.
