From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Fri, 31 Oct 2025 18:21:00 +0000
Message-ID: <456881.r3405538919@nixpkgs.nixlore.dev>
In-Reply-To: <456881@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#pullrequestreview-3405538919
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/08dacfca559e1d7da38f3cf05f1f45ee9bfd213c/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86_64-linux*
- [x] executables tested on *x86_64-linux*
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More, tested after rebasing the branch onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/08dacfca559e1d7da38f3cf05f1f45ee9bfd213c):

- [x] license still matches upstream
- [x] `electrum` starts
- [x] `electrum` lists known transaction
- [x] `electrum` lists known addresses

##### Possible improvements

I'm wondering whether it would be a good idea to include a comment, stating that `enablePythonEcdsa` explicitly adds those dependencies that (are currently known to) use python-ecdsa, and also the reason why these dependencies are singled out.  Otherwise this selection might look unmotivated to someone who needs to work on the file in the future.  But that's certainly not a blocker for that PR.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
