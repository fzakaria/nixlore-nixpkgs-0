From: "FrostKiwi" <FrostKiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.imaginary.enable option
Date: Sat, 20 Dec 2025 14:55:37 +0000
Message-ID: <460300.c3677878571@nixpkgs.nixlore.dev>
In-Reply-To: <460300@nixpkgs.nixlore.dev>
References: <460300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460300#issuecomment-3677878571
X-GitHub-Login: FrostKiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported in https://github.com/pulsejet/memories/issues/1590 , I think 7559f30 may have caused an issue. The new default broke the admin panel of https://github.com/pulsejet/memories by (considering it was fine during Nextcloud 31, a point I don't quite understand yet) taking away the ability of the admin panel to change that list.
