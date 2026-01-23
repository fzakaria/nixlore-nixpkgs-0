From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Fri, 23 Jan 2026 15:01:16 +0000
Message-ID: <483085.c3790636850@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-3790636850
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> janv. 23 14:58:20 mjolnir auditctl[391450]: There was an error in line 2 of /nix/store/wvrq7i4cyqfn54c05h2qra65vmn6jkf6-audit.rules/audit.rules

You have an error in one of your audit rules.
