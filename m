From: "timow" <timow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Tue, 25 Aug 2026 20:30:34 +0000
Message-ID: <425585.rc3857071550@nixpkgs.nixlore.dev>
In-Reply-To: <425585.rc3813868428@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.rc3813868428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r3857071550
X-GitHub-Login: timow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/003-gcc-pragma-ignore-cast-error.patch b/pkgs/by-name/pl/plwm/003-gcc-pragma-ignore-cast-error.patch
> @@ -0,0 +1,31 @@
> [...]
> + 	void *p;
> + 
> + 	PL_TRY(PL_get_pointer_ex(ptr, &p));
> +-	
> ++
> + 	free(p);
> + 	return TRUE;
> + }

Thanks, done.
