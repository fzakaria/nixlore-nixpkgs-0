From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: unifi
Date: Fri, 18 Sep 2026 06:23:45 +0000
Message-ID: <564447.c5726067039@nixpkgs.nixlore.dev>
In-Reply-To: <564447@nixpkgs.nixlore.dev>
References: <564447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564447#issuecomment-5726067039
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mongodb is non-free, so won't be built by Hydra. It needs quite a bit of RAM and time. Looks like it is OOM'ing, maybe try building it on another machine.
