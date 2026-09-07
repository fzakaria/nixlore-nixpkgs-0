From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: don't build with sanitizer on
Date: Mon, 07 Sep 2026 10:49:05 +0000
Message-ID: <546987.c5569492696@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987#issuecomment-5569492696
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a maintainer of Qt packages, but it seems pretty clear by looking at the cmake files and history that this is a debug feature, and not something that should be enabled in the release.
