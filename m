From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virt-secret-init-encryption.service fails to start
Date: Fri, 06 Mar 2026 08:09:00 +0000
Message-ID: <496836.c4010222138@nixpkgs.nixlore.dev>
In-Reply-To: <496836@nixpkgs.nixlore.dev>
References: <496836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496836#issuecomment-4010222138
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, you cannot assume anything under `/usr` exists. You must put a proper path there. Not to mention, there are other things that need fixing.

That is only partially true. `/usr/bin/env` always exists on NixOS: https://nixos.org/manual/nixos/stable/#sec-activation-script-nixos-snippets

But that's the only thing in `/usr/bin` one can rely one
