From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpm-cmake: cmake doen't find CPM
Date: Wed, 14 Jan 2026 17:48:47 +0000
Message-ID: <480099.c3750844311@nixpkgs.nixlore.dev>
In-Reply-To: <480099@nixpkgs.nixlore.dev>
References: <480099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480099#issuecomment-3750844311
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cpm-cmake` is provided mainly to unvendor CPM. You'll have to symlink `cmake/CPM.cmake` to `$out/share/cpm/CPM.cmake`; I'm not aware of any better ways to do this at this moment.
