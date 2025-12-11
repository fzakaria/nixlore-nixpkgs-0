From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.2.0 -> 5.3.0
Date: Thu, 11 Dec 2025 00:11:07 +0000
Message-ID: <457476.rc2608649189@nixpkgs.nixlore.dev>
In-Reply-To: <457476@nixpkgs.nixlore.dev>
References: <457476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457476#discussion_r2608649189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -20,7 +20,17 @@
> [...]
> +    IMAP_AUTH_URL={imap.gmail.com:993/imap/ssl/novalidate-cert}
> +    ```
> +  - After:
> +    ```env
> +    IMAP_AUTH_URL=imap.mydomain.com:993
> +    IMAP_ENCRYPTION_METHOD=ssl
> +    IMAP_CERTIFICATE_VALIDATION=false
> +    ```

We do not need to duplicate this. Since this is a change to the package, not module, I think the other release notes are enough.
