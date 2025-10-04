From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dctrl-tools: init 2.24-2
Date: Sat, 04 Oct 2025 19:58:39 +0000
Message-ID: <448359.c3368506299@nixpkgs.nixlore.dev>
In-Reply-To: <448359@nixpkgs.nixlore.dev>
References: <448359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448359#issuecomment-3368506299
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fighting a little bit with Darwin builds, (I don't have easy access to Darwin machines), it seems a little tough to build.
Since the package is mostly targeting `dpkg` users, I don't think it would be a problem to mark it as `lib.platforms.linux`.
