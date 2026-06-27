From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 10:23:57 +0000
Message-ID: <535825.c4816730540@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4816730540
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually in `unstable`, I would ideally force `linuxManualConfig` users to specify a `features` argument in order to make the mandatory nature of specifying `features` more explicit:

`feature ? {},` would become `features,` in `build.nix`.
