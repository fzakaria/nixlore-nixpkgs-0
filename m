From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] blender: 5.2.3 -> 5.3.1
Date: Mon, 30 Nov 2026 23:25:52 +0000
Message-ID: <583448.c7295108232@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448#issuecomment-7295108232
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sifmelcara What Nvidia driver version are you using? Per upstream 620+ is required (I’m not currently using that version though so haven’t tested yet).
> 
> update: okay testing on 620 it says not supported. It’s enabled in the config and the lib is there though so will have to debug. I don’t consider this a blocker to merge though, since it’s a new feature not a regression.

Yes that shouldn't block this PR. It actually works if I run blender with [`__NV_SIGNED_LOAD_CHECK=none` env var](https://download.nvidia.com/XFree86/Linux-x86_64/620.73.04/README/ngx.html), so I think it's probably caused by NixOS' custom way of nvidia driver installation
