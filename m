From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_{4,6,7,8}: use `install_name_tool` to set rpath on Darwin
Date: Wed, 07 Oct 2026 19:54:10 +0000
Message-ID: <567430.c6045677812@nixpkgs.nixlore.dev>
In-Reply-To: <567430@nixpkgs.nixlore.dev>
References: <567430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567430#issuecomment-6045677812
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note this does not need to go through staging.

It’s rebased on master now.

> I'm not knowledge enough about Darwin to say if this is fully correct, but it at least looks to me like it makes sense, as you are one of the main Darwin maintainers for nixpkgs I will trust you on this.

It should be doing the same thing that `patchelf` is doing. Am I waiting on approvals before merging?
