From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ctrl-os: handle team with external membership
Date: Sun, 11 Jan 2026 15:51:21 +0000
Message-ID: <478793.rc2679773528@nixpkgs.nixlore.dev>
In-Reply-To: <478793.patch.b9900f0f0fd8@nixpkgs.nixlore.dev>
References: <478793@nixpkgs.nixlore.dev> <478793.patch.b9900f0f0fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478793#discussion_r2679773528
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/localzone/default.nix b/pkgs/development/python-modules/localzone/default.nix
> @@ -42,6 +42,5 @@ buildPythonPackage rec {
>      homepage = "https://localzone.iomaestro.com";
>      changelog = "https://github.com/ags-slc/localzone/blob/v${version}/CHANGELOG.rst";
>      license = lib.licenses.bsd3;
> -    maintainers = with lib.maintainers; [ flyfloh ];

This again has nothing to do with the change described in the PR description. That being said I haven't done much on these packages in a long time so I am okay with this change.
