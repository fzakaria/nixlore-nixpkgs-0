From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perry: init at 0.5.1664
Date: Mon, 02 Nov 2026 11:23:12 +0000
Message-ID: <581982.rc4441770445@nixpkgs.nixlore.dev>
In-Reply-To: <581982.rc4438747574@nixpkgs.nixlore.dev>
References: <581982@nixpkgs.nixlore.dev> <581982.rc4438747574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581982#discussion_r4441770445
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perry/package.nix b/pkgs/by-name/pe/perry/package.nix

The `openssl-sys` library that Perry is built against requires either a vendored OpenSSL (which was disabled by the parameter `OPENSSL_NO_VENDOR=1` above) or the system OpenSSL, which is what I provided to it
