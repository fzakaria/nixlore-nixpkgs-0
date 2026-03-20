From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim dont wrap lua path
Date: Fri, 20 Mar 2026 16:03:52 +0000
Message-ID: <500416.c4099270439@nixpkgs.nixlore.dev>
In-Reply-To: <500416@nixpkgs.nixlore.dev>
References: <500416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500416#issuecomment-4099270439
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I am a bit annoyed to lose that though I dont think it's much of an issue in the context of nixpkgs, as transitive lua deps concern a few plugins and probably not many users run nvim --cmd.

I think it's okay.
People who use a non-nix plugin manager would only have dependencies available after `init.lua`, too.
