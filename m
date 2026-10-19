From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Mon, 19 Oct 2026 20:49:39 +0000
Message-ID: <575750.c6277012124@nixpkgs.nixlore.dev>
In-Reply-To: <575750@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#issuecomment-6277012124
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we split this pr into one pr that adds zls 17 and another pr that changes the defaults and addresses breakage. I think adding zls 17 w/o changing the default makes sense since zig 17 already exists and the default is zig 16.

In theory yes, but as explained above, the reason why `zig_0_17` already exists is because zls 0.17 wasn't released yet when I created #569523. If it had existed at that time, I would have done the same as in #509719 (i.e. create `{zig,zls}_0_17` and update the defaults).

> > remove [the default `zig` and `zls`] and effectively force everyone to be explicit about the version they want.
>
> I like this idea.

I think this is also the way I would prefer.

cc @RossComputerGuy @moni-dz @einetuer @jmbaur (zig + zls maintainers)
