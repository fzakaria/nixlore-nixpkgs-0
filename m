From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.imaginary.enable option
Date: Sat, 20 Dec 2025 18:29:43 +0000
Message-ID: <460300.c3678018005@nixpkgs.nixlore.dev>
In-Reply-To: <460300@nixpkgs.nixlore.dev>
References: <460300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460300#issuecomment-3678018005
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this change is wrong, but it could have been documented better. In case the previews were manually configured before, this is overwritten with the default values from the module during the upgrade to nixos-25.11.
