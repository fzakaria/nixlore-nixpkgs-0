From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: move home directory creation to systemd-tmpfiles
Date: Wed, 08 Oct 2025 11:33:38 +0000
Message-ID: <449251.r3314020422@nixpkgs.nixlore.dev>
In-Reply-To: <449251@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251#pullrequestreview-3314020422
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say anything about the Perl code and I wonder whether it's worth it to change it at all. I want Userborn to eventually entirely replace the Perl script.

I encourage you to use `services.userborn.enable = true`. Then everything already works as expected.
