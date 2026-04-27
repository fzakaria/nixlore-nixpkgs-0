From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/getty: getty no longer shows /etc/issue
Date: Mon, 27 Apr 2026 17:50:08 +0000
Message-ID: <514060.c4329267409@nixpkgs.nixlore.dev>
In-Reply-To: <514060@nixpkgs.nixlore.dev>
References: <514060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514060#issuecomment-4329267409
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am also experiencing this. i experimented a bit and it seems like if i manually append `--issue-file /etc/issue` to agetty it works
