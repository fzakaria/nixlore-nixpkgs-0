From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Sun, 14 Jun 2026 20:42:34 +0000
Message-ID: <529449.c4702992785@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4702992785
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also wary of the change to the module that removes the declarative options and myself find what @jfly proposed to be reasonable. But I will continue to think about it. 

The major issue I currently see what happens on an already deployed `syncthing` instance now whose settings vastly differ between one apply?

Does the `PATCH` that this module has been changed to sufficiently make sure that its impossible that previously applied options that are now removed survive an apply from a previous deployment?
