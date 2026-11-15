From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xjump-sdl: init at 3.0.7
Date: Sun, 15 Nov 2026 15:35:35 +0000
Message-ID: <502688.c6896952210@nixpkgs.nixlore.dev>
In-Reply-To: <502688@nixpkgs.nixlore.dev>
References: <502688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502688#issuecomment-6896952210
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the code depends on Linux-specific functions (`getrandom`, `flock`); updated the `meta.platforms`.
