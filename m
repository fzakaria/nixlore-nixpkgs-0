From: "FrostKiwi" <FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.imaginary.enable option
Date: Sun, 21 Dec 2025 09:40:20 +0000
Message-ID: <460300.c3678640887@nixpkgs.nixlore.dev>
In-Reply-To: <460300@nixpkgs.nixlore.dev>
References: <460300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460300#issuecomment-3678640887
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it could have been documented better

Nixpkgs does the "opportunistic PR thing", so I'm totally happy there are continuous updates <3. It's also on the nextcloud instance admins to know their settings.

> In case the previews were manually configured before, this is overwritten with the default values from the module during the upgrade to nixos-25.11

It's true for NixOS in general, but this creates a bit of a rift between what is configured by the Admin Panel and what is configured by nix. If you follow the official Docs, the page regarding that feature https://memories.gallery/file-types/ , the very first thing it says, in a red warning box is, don't set this yourself, use the UI. So it's a bit of a clash.

> **Use the admin interface**
>
> It is **strongly recommended** that you use the Memories admin interface to configure file type support. This will ensure that your configuration is valid and that you do not accidentally disable support for any file types.

But then again, maybe memories should update, considering there are previews for Krita files and text documents that nix defines and I'm not sure memories respects that, so it's yet another clash of what is needed for memories vs what's needed Nextcloud wide...
