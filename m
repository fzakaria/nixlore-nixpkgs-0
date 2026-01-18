From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Sun, 18 Jan 2026 20:58:32 +0000
Message-ID: <461327.c3765739790@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3765739790
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is not a skill issue on my side, I see two main solutions : 
- Set dbus to use broker
- Use a static user in the service to allow dbus-daemon to check the `UID` (not tested but seems to be what is said in issues and discussions).

Or just wait for : https://github.com/NixOS/nixpkgs/issues/299476 and https://github.com/NixOS/nixpkgs/issues/297756 to be fixed
