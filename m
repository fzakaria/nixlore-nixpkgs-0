From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 20:10:41 +0000
Message-ID: <550245.c5361116418@nixpkgs.nixlore.dev>
In-Reply-To: <550245@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#issuecomment-5361116418
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should openFirewall really open the remote build port as well? I"m not quite sure if we should consider the latter more sensitive. On the other hand, the remote build system seems to employ some (superficially solid looking) crypto for authentication and encryption, so I guess it should be fine.

I don't think this is such a big issue, as the ESPHome web UI also has zero authentication, so anyone opening the firewall to it without any reverse proxy is (hopefully) doing this on a trusted network anyway
