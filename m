From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sure: init at 0.7.1
Date: Sat, 30 May 2026 07:31:02 +0000
Message-ID: <506299.rc3328385010@nixpkgs.nixlore.dev>
In-Reply-To: <506299.rc3328369159@nixpkgs.nixlore.dev>
References: <506299@nixpkgs.nixlore.dev> <506299.rc3328369159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506299#discussion_r3328385010
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sure/package.nix b/pkgs/by-name/su/sure/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/we-promise/sure/releases/tag/v${version}";
> +    description = "Personal finance app for everyone";
> +    homepage = "https://sure.am/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [
> +      pjrm
> +    ];

As for the `maintainer-list.nix` file:

```nix
_74k1 = {
  email = "git.t@betsumei.com";
  github = "74k1";
  githubId = 49000471;
  matrix = "@74k1:matrix.org";
  name = "Tim";
  keys = [ { fingerprint = "46F3 422F 63A3 1369 7EAB  83D5 1CF1 55F7 6F21 3503
"; } ];
};
```
