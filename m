From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (Part 3) various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sun, 23 Aug 2026 17:06:10 +0000
Message-ID: <481639.c5387233931@nixpkgs.nixlore.dev>
In-Reply-To: <481639@nixpkgs.nixlore.dev>
References: <481639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481639#issuecomment-5387233931
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks the toxvpn service, because `/run/toxvpn` is no longer owned by the `toxvpn` user
