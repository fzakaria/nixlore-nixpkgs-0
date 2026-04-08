From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: generated systemd unit leads to seccomp violation coredump
Date: Wed, 08 Apr 2026 13:43:39 +0000
Message-ID: <506696.c4206688948@nixpkgs.nixlore.dev>
In-Reply-To: <506696@nixpkgs.nixlore.dev>
References: <506696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506696#issuecomment-4206688948
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use `disabledModules` and import the unstable module. That would work, but using them separately is risky.
