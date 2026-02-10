From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/azure-image: add additionalSize option
Date: Tue, 10 Feb 2026 09:50:49 +0000
Message-ID: <485252.r3777898403@nixpkgs.nixlore.dev>
In-Reply-To: <485252@nixpkgs.nixlore.dev>
References: <485252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485252#pullrequestreview-3777898403
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a qualified reviewer for the azure image as I've never used NixOS on Azure.

All I did here was work to provide unified options across most/all nixpkgs image builders for

a) system.build.image (used for nixos-rebuild build-image)
b) virtualisation.diskSize

So I am not a huge fan of adding new image-specific options for features that are generally useful for image builders and already a thing in other images. I'd prefer giving a generic `additionalDiskSpace` option a try first tbh.
