From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9.2 -> 2.10.0, update source
Date: Tue, 04 Aug 2026 18:40:51 +0000
Message-ID: <537648.c5183175185@nixpkgs.nixlore.dev>
In-Reply-To: <537648@nixpkgs.nixlore.dev>
References: <537648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537648#issuecomment-5183175185
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RIP

it seems fedora has accepted the new upstream https://src.fedoraproject.org/rpms/ncdu/blob/rawhide/f/ncdu.spec#_16

i tried to fix the zig.fetchDeps issue, but I have no idea why the result does not get unpacked in the FOD. It's ugly, but the workaround _works_.
