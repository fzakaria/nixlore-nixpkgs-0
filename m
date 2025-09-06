From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: polkit native privilege escalation
Date: Sat, 06 Sep 2025 17:39:57 +0000
Message-ID: <440701.c3262752779@nixpkgs.nixlore.dev>
In-Reply-To: <440701@nixpkgs.nixlore.dev>
References: <440701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440701#issuecomment-3262752779
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in fact, adding polkit support as you describe wouldn’t solve the issue that you still need to run as root, so run0 support would be ideal.

(I don’t recall offhand, but I don’t think nixos-rebuild supports privilege escalation before switch at all? Besides, yours is failing during eval, so… hm.)
