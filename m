From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] insomnia: 12.2.0 -> 12.6.0
Date: Tue, 16 Jun 2026 18:47:59 +0000
Message-ID: <524112.c4722202099@nixpkgs.nixlore.dev>
In-Reply-To: <524112@nixpkgs.nixlore.dev>
References: <524112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524112#issuecomment-4722202099
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favour of #532410, which bumps straight to 13.0.0. 12.6.0 carried the desktop-launch `write EPIPE` regression (Kong/insomnia#9951), and Kong fixed it in the 13.0.0 line, so there is no need to land 12.6.0. The bump continues in #532410.
