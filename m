From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: electron-unwrapped
Date: Tue, 17 Mar 2026 20:10:04 +0000
Message-ID: <500399.c4077712907@nixpkgs.nixlore.dev>
In-Reply-To: <500399@nixpkgs.nixlore.dev>
References: <500399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500399#issuecomment-4077712907
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up having my nixos installs tracking the integration branch in my own fork of nixpkgs, it makes it trivial to cherry pick these kind of commits, as well as include some changes of mine that haven't been upstreamed yet, and testing out other contributor's pull requests. Of course it does imply rebasing this branch on top of unstable twice a week.
