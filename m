From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Mon, 06 Oct 2025 12:42:38 +0000
Message-ID: <449123.rc2406052818@nixpkgs.nixlore.dev>
In-Reply-To: <449123.patch.abc82de435ee@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev> <449123.patch.abc82de435ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#discussion_r2406052818
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -683,6 +661,15 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> - `map`
> - `null`
> - `placeholder`
> - `removeAttrs`
> - `scopedImport`
> - `throw`
> - `toString`
> - `true` |

This is written as a placeholder to make it easier to later decide what should be added to each category.

For convenience, here is the rendered table:

| Use `builtins` | Omit `builtins` |
|----------------|-----------------|
|
- `builtins.abort`
- `builtins.baseNameOf`
- `builtins.break`
- `builtins.derivation`
- `builtins.derivationStrict`
- `builtins.dirOf`
- `builtins.false`
- `builtins.fetchGit`
- `builtins.fetchMercurial`
- `builtins.fetchTarball`
- `builtins.fetchTree`
- `builtins.fromTOML`
- `builtins.import`
- `builtins.isNull`
- `builtins.map`
- `builtins.null`
- `builtins.placeholder`
- `builtins.removeAttrs`
- `builtins.scopedImport`
- `builtins.throw`
- `builtins.toString`
- `builtins.true` |
- `abort`
- `baseNameOf`
- `break`
- `derivation`
- `derivationStrict`
- `dirOf`
- `false`
- `fetchGit`
- `fetchMercurial`
- `fetchTarball`
- `fetchTree`
- `fromTOML`
- `import`
- `isNull`
- `map`
- `null`
- `placeholder`
- `removeAttrs`
- `scopedImport`
- `throw`
- `toString`
- `true` |
