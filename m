From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pingvin-share: mark as EOL
Date: Fri, 07 Nov 2025 18:09:41 +0000
Message-ID: <426035.rc2504865060@nixpkgs.nixlore.dev>
In-Reply-To: <426035.patch.d1fdd1960eb9@nixpkgs.nixlore.dev>
References: <426035@nixpkgs.nixlore.dev> <426035.patch.d1fdd1960eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426035#discussion_r2504865060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -78,6 +78,8 @@
>  
>  - The `dovecot` systemd service was renamed from `dovecot2` to `dovecot`. The former is now just an alias. Update any overrides on the systemd unit to the new name.
>  
> +- The `pingvin-share` package has officially been discontinued by upstream and the package has thus been marked as vulnerable.
> +

```suggestion
```
users of the package will definitely notice that
