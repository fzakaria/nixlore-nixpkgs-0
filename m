From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/initrd: reject /dev/root in fileSystems by default
Date: Thu, 04 Jun 2026 14:08:39 +0000
Message-ID: <526820.c4622916482@nixpkgs.nixlore.dev>
In-Reply-To: <526820@nixpkgs.nixlore.dev>
References: <526820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526820#issuecomment-4622916482
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems a little overengineered to me. I doubt it will be necessary. Overeager assertions have not served us well historically (e.g. they turn out to rely on wrong assumptions or are hard to retroactively understand or introduce new undesirable behaviour).
