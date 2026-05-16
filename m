From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicale: allow setting the user on service.radicale
Date: Sat, 16 May 2026 00:27:07 +0000
Message-ID: <468049.c4464727255@nixpkgs.nixlore.dev>
In-Reply-To: <468049@nixpkgs.nixlore.dev>
References: <468049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468049#issuecomment-4464727255
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am already planning to add DynamicUser in a way that still works with setting `settings.storage.filesystem_folder`.
For that exposing the user/group setting helps to reference/change the user/group for the filesystem folder without relying on service module internals when doing so from outside the module.

I plan to migrate my own deployment of the service soon, when doing so I will try to make a suitable PR.
