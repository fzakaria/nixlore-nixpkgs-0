From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Sun, 08 Mar 2026 09:48:54 +0000
Message-ID: <496820.c4018751160@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4018751160
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems the easiest way is to set `SupplementaryGroups` for openbao's service config to acme group (if you are using it) or whatever group you gave permission for the certs

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#SupplementaryGroups=

some examples:

https://github.com/search?q=lang:Nix%20SupplementaryGroups%20DynamicUser&type=code
