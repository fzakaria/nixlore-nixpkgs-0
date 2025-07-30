From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:27:28 +0000
Message-ID: <429553.rc2242899639@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2242881640@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2242881640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2242899639
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -9,35 +9,42 @@
> [...]
> -      description = "Linux Audit daemon";
> +      description = "Security Audit Logging Service";
>        documentation = [ "man:auditd(8)" ];
>        wantedBy = [ "sysinit.target" ];
> -      after = [
> -        "local-fs.target"
> -        "systemd-tmpfiles-setup.service"
> -      ];

Yeah I didn't think of this use-case as I wasn't aware of your PRs. Fixed now.
