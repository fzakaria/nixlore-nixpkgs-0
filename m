From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-resty-hmac-ffi: init at 0.06-1
Date: Tue, 03 Feb 2026 14:56:15 +0000
Message-ID: <484635.r3745773136@nixpkgs.nixlore.dev>
In-Reply-To: <484635@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635#pullrequestreview-3745773136
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, this package does not *vendor* `lua-resty-string`, it tries to *install* it automatically. That won't work in Nix.
