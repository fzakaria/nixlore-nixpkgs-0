From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virt-secret-init-encryption.service fails to start
Date: Fri, 06 Mar 2026 14:23:15 +0000
Message-ID: <496836.c4012043901@nixpkgs.nixlore.dev>
In-Reply-To: <496836@nixpkgs.nixlore.dev>
References: <496836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496836#issuecomment-4012043901
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no reason to rely on such impurities when things can be, yknow, packaged correctly. If software in nixpkgs relies on those paths, that's a packaging bug.

From looking at the documentation of NixOS and nixpkgs, at first glance, I can't see how you can opt-out from having `/usr/bin/env` on a NixOS system. 

> /usr/bin/env [...]  do not exist on my system.

How did you achieve that?
