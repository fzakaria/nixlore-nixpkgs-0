From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swytch: init at 1.6.0
Date: Wed, 28 Oct 2026 21:31:25 +0000
Message-ID: <579327.rc4406295334@nixpkgs.nixlore.dev>
In-Reply-To: <579327.patch.eda2ab702af8@nixpkgs.nixlore.dev>
References: <579327@nixpkgs.nixlore.dev> <579327.patch.eda2ab702af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579327#discussion_r4406295334
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -31943,6 +31917,12 @@
>      githubId = 36118348;
>      keys = [ { fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE"; } ];
>    };
> +  withinboredom = {

Has the author agreed to maintain the Nix package? The maintainers field only represents who maintains the package in Nixpkgs, not who works on the project upstream. Most upstream developers have no involvement with our packages, which is why I'm asking, but if they do want to (and are fine with being pinged for e.g. PR reviews) then that's fine.
