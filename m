From: "dalz" <dalz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prosody: TLS got broken after updating to 25.11
Date: Fri, 26 Dec 2025 11:59:02 +0000
Message-ID: <445565.c3692766151@nixpkgs.nixlore.dev>
In-Reply-To: <445565@nixpkgs.nixlore.dev>
References: <445565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445565#issuecomment-3692766151
X-GitHub-Login: dalz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed my configuration by adding `certificates = "/etc/prosody/certs"` to `services.prosody.extraConfig`. Before the update Prosody would try to find certificates in that directory, but now it looks for them in `/run/prosody/certs`.
