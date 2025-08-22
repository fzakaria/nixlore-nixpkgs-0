From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Fri, 22 Aug 2025 18:00:50 +0000
Message-ID: <435928.c3215181935@nixpkgs.nixlore.dev>
In-Reply-To: <435928@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#issuecomment-3215181935
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the error message is better:

```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "mariadb-client" at /nix/store/vq1amd7v2kasbcfcck5rkrw41frjgg48-source/pkgs/by-name/ta/tango-database/package.nix:9'
```
