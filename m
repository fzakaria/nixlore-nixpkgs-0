From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Thu, 21 Aug 2025 16:38:09 +0000
Message-ID: <435341.c3211338949@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3211338949
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building from master works as per my screenshot

Oh sorry, I misunderstood what was going on there.

I guess this might be difficult to reproduce on nixos.  Could you share the output of `dotnet --info` in the same context where you were running it, and also try running it without `dotnet` in your path and with `DOTNET_ROOT` unset?
