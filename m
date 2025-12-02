From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Tue, 02 Dec 2025 15:02:30 +0000
Message-ID: <459211.rc2581583965@nixpkgs.nixlore.dev>
In-Reply-To: <459211@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2581583965
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -11,6 +11,8 @@
>  
>  - `spoof` has been removed, as there are many issues upstream with it working on modern OS versions, and it appears to be unmaintained.
>  
> +- `nerdctl` has been updated to v2 but there are no obvious breaking changes or a migration guide.

The release notes have few lines, so this new line often conflicts with other PRs.
I'd like to remove this part in this PR.
