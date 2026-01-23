From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fastdds: init at 3.4.1
Date: Fri, 23 Jan 2026 22:26:54 +0000
Message-ID: <483187.c3792843415@nixpkgs.nixlore.dev>
In-Reply-To: <483187@nixpkgs.nixlore.dev>
References: <483187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483187#issuecomment-3792843415
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and welcome to nixpkgs! A couple of broad comments:

- I think we only want pkg definitions here. E.g. the flake.nix should be removed. For more information [see here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)
- See [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) for commit conventions. There should only be one commit, and the title message is close, but I think it should be the pname e.g. `fastdds` instead of the name with spaces.
