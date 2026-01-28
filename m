From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 28 Jan 2026 10:04:04 +0000
Message-ID: <483099.c3810270716@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3810270716
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mynacol The build is failing for me.  It looks like npm is trying to fetch packages during the build:

```
Error: couldn't fetch node_modules/@esbuild/android-x64 at https://registry.npmjs.org/@esbuild/android-x64/-/android-x64-0.20.2.tgz: unknown error
Error: couldn't fetch node_modules/diff at https://registry.npmjs.org/diff/-/diff-5.0.0.tgz: unknown error
```
