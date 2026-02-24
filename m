From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lager
Date: Tue, 24 Feb 2026 07:21:39 +0000
Message-ID: <493431.c3949737548@nixpkgs.nixlore.dev>
In-Reply-To: <493431@nixpkgs.nixlore.dev>
References: <493431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493431#issuecomment-3949737548
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering how these things happen... did lager build when it was merged, then boost got updated and broke lager?

Exactly.

It doesn't help `lager` and some friends that were introduced as dependencies of Krita no longer have a maintainer in Nixpkgs and have been unupdated for a while. If you rely on Krita, consider becoming a maintainer for them. <https://github.com/NixOS/nixpkgs/tree/master/maintainers#readme>. See also discussion in PR.
