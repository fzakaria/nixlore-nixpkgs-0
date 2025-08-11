From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 11 Aug 2025 12:04:29 +0000
Message-ID: <428076.rc2266499306@nixpkgs.nixlore.dev>
In-Reply-To: <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2266499306
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -14,6 +14,10 @@
> 
> +- `nixVersions.nix_2_3` has been dropped because it was insecure and unmaintained.

Should this also mention `nixVersions.minimum`, which has also been removed?

On the one hand, aliases don't usually need to be mentioned in release notes. On the other hand, this alias is more like a meta package that isn't tightly coupled to 2.3.


```suggestion
- `nixVersions.nix_2_3` has been dropped because it was insecure and unmaintained.
  Its `nixVersions.minimum` alias has also been dropped for the same reason.
```


```suggestion
- `nixVersions.nix_2_3` and `nixVersions.minimum` have been dropped because they were insecure and unmaintained.
```

?
