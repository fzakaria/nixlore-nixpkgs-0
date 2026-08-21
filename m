From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 19:13:52 +0000
Message-ID: <544393.c5374186099@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5374186099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding port 5353 from above: that is opened by avahi with the [services](https://search.nixos.org/options?channel=unstable&query=services).[avahi](https://search.nixos.org/options?channel=unstable&query=services.avahi).[openFirewall](https://search.nixos.org/options?channel=unstable&query=services.avahi.openFirewall) option.
