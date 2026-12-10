From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Thu, 10 Dec 2026 19:40:39 +0000
Message-ID: <600240.rc4878121126@nixpkgs.nixlore.dev>
In-Reply-To: <600240.patch.33b8ef4a4550@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.patch.33b8ef4a4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4878121126
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,36 @@
> +{

This looks good.

But do you need to specify a dependency on systemd? Nix runs on distros without systemd such as alpine and void.
