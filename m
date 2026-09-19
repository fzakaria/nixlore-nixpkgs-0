From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud35: init at 35.0.0
Date: Sat, 19 Sep 2026 17:10:07 +0000
Message-ID: <564265.rc4053941795@nixpkgs.nixlore.dev>
In-Reply-To: <564265.rc4053368450@nixpkgs.nixlore.dev>
References: <564265@nixpkgs.nixlore.dev> <564265.rc4053368450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564265#discussion_r4053941795
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix

Yes, but is not recommended for 33 (which we still support): https://docs.nextcloud.com/server/33/admin_manual/installation/system_requirements.html#server
AFAIK there is no major improvement with PHP 8.5, so we have no strong reason to do the upgrade right now.
We can just wait until nextcloud33 is dropped.
