From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dovecot: warning asking to move global settings before `local_name` settings
Date: Sat, 30 May 2026 20:45:40 +0000
Message-ID: <525365.c4584636233@nixpkgs.nixlore.dev>
In-Reply-To: <525365@nixpkgs.nixlore.dev>
References: <525365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525365#issuecomment-4584636233
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dblsaiko thank you very much, that workaround works.
@Jappie3 thank you very much as well, your PR works as well without the previous workaround,
though indeed it may not be enough to put globals first since the same ordering problem may happen too when defining [multiple databases](https://doc.dovecot.org/main/core/config/auth/multiple.html) when one wants `passdb sql` to be tried before `passdb pam`.
