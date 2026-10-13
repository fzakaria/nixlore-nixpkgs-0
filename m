From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minio: drop, minio-client: mark with knownVulnerabilities
Date: Tue, 13 Oct 2026 12:02:15 +0000
Message-ID: <572974.rc4258353780@nixpkgs.nixlore.dev>
In-Reply-To: <572974.rc4250071162@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev> <572974.rc4250071162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974#discussion_r4258353780
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -88,6 +88,8 @@
>  
>  - `keychain` has been updated to 3.x.x, which is a major and breaking rewrite of the program, including its CLI arguments. See [v3](https://github.com/danielrobbins/keychain/releases/tag/3.0.0) release notes for details and migration.
>  
> +- `minio-client` is no longer maintained and scheduled for removal in 27.05.

After asking on matrix @thunze thankfully pointed out that package removale no longer need a release note entry:

https://github.com/NixOS/nixpkgs/commit/77b21fad9fe0c8ce050a1d2e6fc6103f5a71591a
