From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-desktop: build from source, update
Date: Tue, 09 Dec 2025 23:26:57 +0000
Message-ID: <469399.c3634713017@nixpkgs.nixlore.dev>
In-Reply-To: <469399@nixpkgs.nixlore.dev>
References: <469399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469399#issuecomment-3634713017
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is somehow broken on macos. The initial error was missing libtool. But even if libtool is provided, the build complains about unknown cmdline flag `-static`...

Disabling macos for now.
