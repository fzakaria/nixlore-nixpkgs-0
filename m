From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Tue, 23 Dec 2025 01:24:48 +0000
Message-ID: <470147.rc2641662256@nixpkgs.nixlore.dev>
In-Reply-To: <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev> <470147.patch.1daa63c6d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#discussion_r2641662256
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -22,6 +22,8 @@
>  
>  - All Log4Shell vulnerability scanners were removed, as they were all unmaintained upstream and are no longer relevant given that the vulnerability has been fixed upstream for several years.
>  
> +- Plugins for the Jetbrains IDEs have been removed from nixpkgs. It is no longer possible to use `jetbrains.plugins.addPlugins` with a plugin name/ID to add that plugin to an IDE. However generally addings plugins to IDEs is still supported, using a list of derivations.

1. [one sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line)
2. maybe this should be two notes?
3. wording suggestions

```suggestion
- Plugins for the JetBrains IDEs have been removed from Nixpkgs.

- `jetbrains.plugins.addPlugins` no longer supports plugin names or ID strings.
  You can still use `addPlugins` with plugin derivations, such as plugins packaged outside of Nixpkgs.
```
