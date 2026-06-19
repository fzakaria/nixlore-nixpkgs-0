From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnome-control-center
Date: Fri, 19 Jun 2026 05:45:15 +0000
Message-ID: <532819.c4748831472@nixpkgs.nixlore.dev>
In-Reply-To: <532819@nixpkgs.nixlore.dev>
References: <532819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532819#issuecomment-4748831472
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what went wrong in your local build.

On Hydra we had transient issues due to large changes in how we build packages (new queue-runner with rough edges).  Now the same-hash .drv shown in logs above built on Hydra and got cached: https://hydra.nixos.org/build/331650742

Let's reopen if you can... find more details about this failure or repeat it.
