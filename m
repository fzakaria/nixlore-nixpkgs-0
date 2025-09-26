From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Sep 2025 20:23:39 +0000
Message-ID: <445342.c3340407345@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3340407345
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (like /etc/crowdsec/local_api_credentials.yaml on NixOS)

on my system, if I test it, `/etc/crowdsec/local_api_credentials.yaml`) isn't read only:

https://github.com/user-attachments/assets/862dd258-1d3a-4dac-8a59-cfe3144f7317

as you can see from the screenshot, it could successfully create the default file.
