From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lldap: File permissions problem for the new required `ldap_user_pass_file` option
Date: Mon, 15 Sep 2025 11:59:16 +0000
Message-ID: <438857.c3291801361@nixpkgs.nixlore.dev>
In-Reply-To: <438857@nixpkgs.nixlore.dev>
References: <438857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438857#issuecomment-3291801361
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I do create the the lldap user but I do not unset DynamicUser. I agree with you this shouldn’t work.

I've been running like that as well.

see https://0pointer.net/blog/dynamic-users-with-systemd.html

> If you pick a user name with User= and combine it with DynamicUser= and the user already exists statically it will be used for the service and the dynamic user logic is automatically disabled. This permits automatic up- and downgrades between static and dynamic UIDs.
