From: "QazCetelic" <QazCetelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.cockpit: Default settings result in failed websocket connection for localhost access
Date: Mon, 07 Sep 2026 18:45:49 +0000
Message-ID: <453337.c5574566431@nixpkgs.nixlore.dev>
In-Reply-To: <453337@nixpkgs.nixlore.dev>
References: <453337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453337#issuecomment-5574566431
X-GitHub-Login: QazCetelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still experiencing this issue with NixOS 26.05 (Yarara)

https://github.com/user-attachments/assets/09416226-ddab-423a-8f00-c8d781def68c

@mlaga97 's workaround still works.
```
services.cockpit.settings.WebService.Origins = lib.mkForce "http://localhost:9090 https://localhost:9090";
```
It seems the maintainers haven't been notified yet in the original comment. @lucasew @alexandru0-dev @lucasew
