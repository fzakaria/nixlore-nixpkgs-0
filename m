From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Mon, 23 Feb 2026 18:26:23 +0000
Message-ID: <492298.c3946521843@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3946521843
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this PR on top of master and it fixes [the build failure](https://hydra.nixos.org/build/322248392) ~but it segfaults immediately when launching~.

EDIT: I was trying to run the unwrapped version. Everything seems to work with the regular one.
