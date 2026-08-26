From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 26 Aug 2026 19:09:16 +0000
Message-ID: <552103.c5429887565@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5429887565
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rajil

> If you can add an example on how to add accounts declaratively as well, that will be great. Also, how to attach a GPG key to the account (for encryption at rest) will be valuable as well.

sure!

> I couldnt find permissions.nix as mentioned in the example.

it was file in the local config the example was hastily pulled out of and redacted, will add a proper example that should be self-contained

> Can recovery port be made a variable so we can specify port other than 8080 (which is used by unifi and a common port)?

you can choose whatever address/port you want to provision onto, and then with stalwart itself, the environmentFile lets you choose the port with `STALWART_RECOVERY_MODE_PORT`
