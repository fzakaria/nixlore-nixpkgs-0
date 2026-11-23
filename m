From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf5: 1.14.6 -> 2.2.0
Date: Mon, 23 Nov 2026 19:27:14 +0000
Message-ID: <592191.c7111626715@nixpkgs.nixlore.dev>
In-Reply-To: <592191@nixpkgs.nixlore.dev>
References: <592191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592191#issuecomment-7111626715
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `xdg-desktop-portal` now pulls in libhdf5 as of recently via `xdg-desktop-portal` -> `flatpak` -> `appstream` -> `vips` -> `matio` -> `hdf5`

Which means that changes to hdf5 will now effect most desktop users. Just need to be aware of that.
