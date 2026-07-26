From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lidarr: harden systemd
Date: Sun, 26 Jul 2026 21:47:21 +0000
Message-ID: <545384.c5085547981@nixpkgs.nixlore.dev>
In-Reply-To: <545384@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384#issuecomment-5085547981
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running this in my config, and after adding chmod to the syscall whitelist it is running fine. I also set it to return `EPERM` rather than segfault as it is much easier to see anything that fails.
