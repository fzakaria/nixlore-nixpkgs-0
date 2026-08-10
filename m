From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add an option to control inclusion of gnome-keyring
Date: Mon, 10 Aug 2026 18:33:02 +0000
Message-ID: <551099.c5244373360@nixpkgs.nixlore.dev>
In-Reply-To: <551099@nixpkgs.nixlore.dev>
References: <551099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551099#issuecomment-5244373360
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion is the niri module should not have `useNautilus` or `useGnomeKeyring` options at all.

Sure, this software is often used with Niri, but Niri itself does not depend on them. They should be configured separately.
