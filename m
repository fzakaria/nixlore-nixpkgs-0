From: "proItheus" <proItheus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymapper: add darwin support
Date: Tue, 30 Jun 2026 20:56:07 +0000
Message-ID: <534688.c4847844717@nixpkgs.nixlore.dev>
In-Reply-To: <534688@nixpkgs.nixlore.dev>
References: <534688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534688#issuecomment-4847844717
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, actually it's already installed by the default install phase, just no execute permission. So I just chmod +x in postInstall.
