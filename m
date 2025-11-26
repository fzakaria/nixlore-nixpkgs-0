From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] fladder: init at 0.8.0
Date: Wed, 26 Nov 2025 13:10:11 +0000
Message-ID: <465019.c3581260164@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019#issuecomment-3581260164
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa would it be okay if I added this to `all-packages.nix` in `top-level` folder:

```
fvpPackageSourceBuilder = callPackage ../development/compilers/dart/package-source-builders/fvp { };
```

and then I call that in the `package.nix`, and do the same for the custom media kit, or its better not to do that?

Like this we can avoid the whole `../../../` relative path issue.

EDIT: For now I am just going to move the fvp file to the Fladder directory. If anything changes and you would wish to do the above I can do that.
