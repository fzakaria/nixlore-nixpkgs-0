From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: /etc/ssh/authorized_keys.d/%u should be created even if services.openssh.enable = false
Date: Mon, 20 Apr 2026 19:29:31 +0000
Message-ID: <511741.c4283689906@nixpkgs.nixlore.dev>
In-Reply-To: <511741@nixpkgs.nixlore.dev>
References: <511741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511741#issuecomment-4283689906
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting usecase, and makes sense to me. /etc/ssh is used by multiple things including both the SSH client and server.
