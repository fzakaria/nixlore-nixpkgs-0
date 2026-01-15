From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add resolution option for Linux boot entries
Date: Thu, 15 Jan 2026 20:14:49 +0000
Message-ID: <480458.c3756682938@nixpkgs.nixlore.dev>
In-Reply-To: <480458@nixpkgs.nixlore.dev>
References: <480458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480458#issuecomment-3756682938
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this sounds great. I'm a little worried about accidental misconfiguration, have you tested whether this boots with an invalid or unsupported resolution? This is a per-entry key that you're configuring globally, a misconfiguration would affect older generations as well. We could configure it per-entry by placing the resolution in the bootspec potentially.
