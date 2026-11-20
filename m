From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 18:40:16 +0000
Message-ID: <590951.c7047685745@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7047685745
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1st: It appears that SIMDE is only relevant as far as SSE goes, and that popcnt is actually not part of SSE4.2 in itself.
