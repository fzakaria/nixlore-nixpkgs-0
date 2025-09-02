From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multipass: failed to open file multipass_root_cert.pem
Date: Tue, 02 Sep 2025 12:03:35 +0000
Message-ID: <439105.c3245031517@nixpkgs.nixlore.dev>
In-Reply-To: <439105@nixpkgs.nixlore.dev>
References: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105#issuecomment-3245031517
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I removed the service and enabled it again on the 2nd system and getting the permission denied on `/usr/local/etc/multipassd/multipass_root_cert.pem`. So setting `a+rx` on every relevant folder for `/usr/local/share/ca-certificates` did change something on the first system.

I can report that **`/usr/local` has wrong permissions** on the 2nd system. The permissions on `/usr/local/etc` are ok tho, now that the file got generated again. `/usr` is ok too, because the symlink `/usr/bin/env` was in place before multipass.
