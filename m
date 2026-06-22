From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Mon, 22 Jun 2026 22:22:54 +0000
Message-ID: <513847.c4773607453@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4773607453
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I only use this for the client side things at present. And I don't really understand the upgrade works.

@satoqz :

> Do feel free to raise any suggestions for improvement upstream. The project's reliance on the plugin system is only going to increase, so I'd like to make sure we don't anger administrators by making it too cumbersome to manage these in practice.

I think - from what I am reading - the entire plugin system is overly complicated due to the upgrade process requiring access to the old plugin and the new plugin in order to complete the upgrade. Please correct me if I misunderstood.

This goes against the principles of a declarative system like nixos, and makes it really hard for us to support this.

There are times we do have to deal with this (thinking Postgres here), but it would be much better if we didn't have to deal with it.

If there was someway of being able to upgrade a plugin by configuring the new plugin without access to the old plugin that would be a lot better.

Alternatively, but this is more complicated, if there was some declarative way of configuring both the old plugin and the new plugin at the same time...
