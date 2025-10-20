From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: add age setting to automatic dump
Date: Mon, 20 Oct 2025 13:18:58 +0000
Message-ID: <450761.rc2444998254@nixpkgs.nixlore.dev>
In-Reply-To: <450761.patch.7bf1b4d04a75@nixpkgs.nixlore.dev>
References: <450761@nixpkgs.nixlore.dev> <450761.patch.7bf1b4d04a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450761#discussion_r2444998254
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -121,6 +121,9 @@
>  
>  - Zig 0.12 has been removed.
>  
> +- `services.forgejo.dump.age` is now enabled by default with a value of `4w`. This default implies the deletion of dumps older than 4 weeks.

```suggestion
- `services.forgejo.dump.age` now defaults to `4w`, which deletes dumps older than 4 weeks. This new behaviour could result in older backups being deleted.
```
