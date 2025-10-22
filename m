From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 14:47:50 +0000
Message-ID: <454358.rc2452371358@nixpkgs.nixlore.dev>
In-Reply-To: <454358.rc2449994427@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.rc2449994427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2452371358
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -325,7 +325,9 @@
>  
>  - `services.dnscrypt-proxy2` was renamed to `services.dnscrypt-proxy` to match the package name. The systemd service is now also `dnscrypt-proxy`, but the old name is still provided as an alias for backwards compatibility.
>  
> -- `services.dnscrypt-proxy` gains a `package` option to specify dnscrypt-proxy package to use.

Please don't make changes to unrelated release notes in your PRs, and submit a PR later against the release notes if you want to make that sort of change.
