From: "deraffe" <deraffe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkmanager: cannot connect to WPA-EAP Wi-Fi due to /etc/ssl/certs/ca-bundle.crt being "invalid"
Date: Tue, 10 Mar 2026 22:00:46 +0000
Message-ID: <476757.c4034736169@nixpkgs.nixlore.dev>
In-Reply-To: <476757@nixpkgs.nixlore.dev>
References: <476757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476757#issuecomment-4034736169
X-GitHub-Login: deraffe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the patches for [`wpa_supplicant`](https://lists.infradead.org/pipermail/hostap/2025-December/044128.html) and [`networkmanager`](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/merge_requests/2334) with an overlay also works. The latter is already included in NetworkManager `1.56.0`.
