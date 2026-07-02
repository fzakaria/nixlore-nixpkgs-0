From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ktexteditor: dbus-broker killed by 0-byte conf file
Date: Thu, 02 Jul 2026 14:40:18 +0000
Message-ID: <537567.c4866965161@nixpkgs.nixlore.dev>
In-Reply-To: <537567@nixpkgs.nixlore.dev>
References: <537567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537567#issuecomment-4866965161
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have literally never seen this before. Are you sure your store isn't simply corrupted? Please run `nix-store --verify --check-contents`.
