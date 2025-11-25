From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Tue, 25 Nov 2025 16:26:22 +0000
Message-ID: <464392.c3576500883@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3576500883
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried reverting `56a5fc5c7880db42af2c497d4488c1218bc952ae` in my tree but didn't seem to mitigate the problem.

I guess that won't fix it? From what I've understood this stopped working:

https://github.com/NixOS/nixpkgs/blob/31a5b695e22425a377bff1ea1763876eb306bafc/pkgs/by-name/li/libcosmicAppHook/libcosmic-app-hook.sh#L16-L26
