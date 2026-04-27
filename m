From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr: 10.5.3 -> 10.6.0
Date: Mon, 27 Apr 2026 11:29:06 +0000
Message-ID: <513968.c4326584526@nixpkgs.nixlore.dev>
In-Reply-To: <513968@nixpkgs.nixlore.dev>
References: <513968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513968#issuecomment-4326584526
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur  AFAIK there is no user of this zmq subsystem. The prometheus frr exporter does not use it, as a package dependent on frr in nixpkgs. Most other Linux distributions also disable this feature (e.g. Arch Linux).
