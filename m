From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: git 2.51.2 -> 2.52.0
Date: Sat, 29 Nov 2025 12:12:18 +0000
Message-ID: <465178.c3591620704@nixpkgs.nixlore.dev>
In-Reply-To: <465178@nixpkgs.nixlore.dev>
References: <465178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465178#issuecomment-3591620704
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One test is currently failing, and will need some change akin to [gitster/git@c4cf8ca](https://github.com/gitster/git/commit/c4cf8caadd407d8b1eafec38b3dfc1f77f61cc19) adding gui--askyesno to the list of executables that don't pass the t1517-outside-repo.sh test.
> > I know there has been some discussion on the Git mailing list about whether there's a better approach to this test when running tests against an installed Git package (as Nixpkgs does) rather than against built-but-not-yet-installed executables (as essentially everyone else does, hence us being the people who hit these problems). I'm not fully up-to-date on those discussions, though, and I don't expect to be able to catch up for at least a week or so.
> 
> It does sound like this is a potentially flaky test (see https://lore.kernel.org/git/xmqqa53inl7y.fsf@gitster.g/), is there a strong reason to not simply add this to the list of flaky tests (or similar section) that are disabled in https://github.com/nixos/nixpkgs/blob/6a49303095abc094ee77dc243a9e351b642e8e75/pkgs/applications/version-management/git/default.nix#L486?

Personally -- speaking as an occasional contributor to upstream Git as well as one of the maintainers of this package -- I'd much rather have these sorts of problems fixed upstream. The problems here aren't specific to Nixpkgs, so I'd prefer the solution to not be specific to Nixpkgs either.
