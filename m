From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 4.5.9 -> 4.6.2
Date: Tue, 09 Jun 2026 18:33:56 +0000
Message-ID: <518557.c4662838433@nixpkgs.nixlore.dev>
In-Reply-To: <518557@nixpkgs.nixlore.dev>
References: <518557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518557#issuecomment-4662838433
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weidly enough, netbox 4.6 is the first "minor release" that doesn't mention any breaking change. But reading the release notes, we still need to upgrade to django 6.

Submitted PR#530025 which upgrades to Django 6, and also adds Netbox 4.6 as a separate package so that Netbox 4.5 will still be available for those that aren't ready to upgrade.
