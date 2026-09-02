From: "GIP2000" <GIP2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 19:45:05 +0000
Message-ID: <558890.c5515366799@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#issuecomment-5515366799
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you only changed the packages that failed in nixpkgs-review to `typescript_5`. But it might be safer to change all packages using typescript to `typescript_5` for now. Then, each maintainer can update their package to `typescript_7` as needed. The build passes, but for example, `typescript-language-server` depends on file paths that `typescript-go` does not have right now.
> 
> https://github.com/NixOS/nixpkgs/blob/f28d0e3ba212e30b96fd84bef8c1cc8b9ec0e2c9/pkgs/by-name/ty/typescript-language-server/package.nix#L28-L32
> 
> Also, `element-desktop` builds even if I remove the `typescript` package from inputs.
> 
> https://github.com/NixOS/nixpkgs/blob/542d015a3a53d34b3a27d8aa821b608984784b0e/pkgs/by-name/el/element-desktop/package.nix#L60
> 
> Could this cause problems when actually running it?

That makes sense, I'll fix those issues, and deal with your other comments.

Thank you for being so helpful, I appreciate the oppurtunity to contribute and appreciate you are spending time helping me do something that you can likely do on your own faster.
