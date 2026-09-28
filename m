From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: don't build with sanitizer on
Date: Mon, 28 Sep 2026 09:32:15 +0000
Message-ID: <546987.c5867244301@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987#issuecomment-5867244301
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point isn't even that we should always build with the flag on, my point is that right now switching the flag to off literally introduces an unexpected null pointer that just _happens_ not to crash horribly. I don't know if this is directly exploitable somehow, but this is not something we should be doing.
