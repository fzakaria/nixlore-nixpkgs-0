From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-proxy: init at 1.0.0
Date: Fri, 12 Jun 2026 22:37:06 +0000
Message-ID: <530918.rc3406577435@nixpkgs.nixlore.dev>
In-Reply-To: <530918.rc3406423354@nixpkgs.nixlore.dev>
References: <530918@nixpkgs.nixlore.dev> <530918.rc3406423354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530918#discussion_r3406577435
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-proxy/package.nix b/pkgs/by-name/st/stalwart-proxy/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      It is built for three scenarios: migrating from legacy servers (Dovecot, Cyrus and other IMAP/POP3/SMTP servers) onto Stalwart one mailbox at a time, migrating between Stalwart versions by running an old and a new deployment side by side, and acting as a cache-locality router in front of a Stalwart cluster so each account is consistently pinned to the same node.
> +    '';
> +    homepage = "https://github.com/stalwartlabs/proxy";
> +    changelog = "https://github.com/stalwartlabs/proxy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = [
> +      lib.licenses.agpl3Only
> +      {
> +        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";

good catch, I created an issue here: https://support.stalw.art/t/stalwartlabs-stalwart-proxy-selv1-or-selv2/628/1
