From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 18:22:42 +0000
Message-ID: <487046.rc3343493071@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3342709994@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3342709994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343493071
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +    inherit pnpm;
> +    fetcherversion = 3;
> +    hash = lib.fakeHash;
> +  }
> +
> +  dontPnpmBuild = true;
> +  postBuild = ''
> +    pnpmBuildHook

> Edit: Especially since the specified hook is potentially an array, while it's not likely here, afaik the idea is that it is always used no matter what.

I'm not sure where you got that idea. It's just a function. It doesn't really matter if `runHook` is used or not.
