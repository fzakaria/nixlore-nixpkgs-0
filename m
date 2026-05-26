From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-proxy: init at 0.1.4
Date: Tue, 26 May 2026 15:02:26 +0000
Message-ID: <520318.c4545383390@nixpkgs.nixlore.dev>
In-Reply-To: <520318@nixpkgs.nixlore.dev>
References: <520318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520318#issuecomment-4545383390
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe I'll just mark it as broken on Darwin then.
> 
> Better set
> 
> ```
> meta.platforms = lib.platforms.linux;
> ```
> 
> or maybe even more restrictive
> 
> ```
> meta.platforms = lib.platforms.linux;
> ```
> 
> That's what other Wayland-specific packages do.

I actually did that in the last forced push. Seems to be a mismatch in Unix API as upstream doesnt support Darwin (and who runs Wayland on Darwin anyway).
