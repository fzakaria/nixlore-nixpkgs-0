From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 16:31:46 +0000
Message-ID: <461756.rc2574116856@nixpkgs.nixlore.dev>
In-Reply-To: <461756.r3521691464@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.r3521691464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2574116856
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -255,6 +255,7 @@ Refer to [upstream upgrade instructions](https://goteleport.com/docs/upgrading/o
>  and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
>  
>  - The `asterisk-lts` package was changed to v22 from v18. The default `asterisk` package was changed to v22 from v20. Asterisk version 18 has been dropped due to being EOL. The `asterisk-stable` (v20) package was unchanged. You may need to update /var/lib/asterisk to match the template files in `${asterisk-...}/var/lib/asterisk`.
> +- `nim1` and respective aliases has been removed due to EOL, please use nim.

nit

```suggestion
- `nim1` and respective aliases have been removed due to entering EOL; please migrate to `nim` (nim 2).
```
