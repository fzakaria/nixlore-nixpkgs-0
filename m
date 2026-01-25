From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 25 Jan 2026 03:01:24 +0000
Message-ID: <480355.c3795875028@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3795875028
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People are going to download NixOS, try to connect to eduroam, its not going to work, they are going to get frustrated, and go back to arch. I already know multiple people that switched back to arch FOR THIS EXACT REASON. You are alienating people.

I think you are being a little hyperbolic. You need to consider that NixOS is not a "typical" Linux distribution. For example, you can't even run any dynamically linked binary you download, which is surely more "alienating" to new users than having to adjust the configuration produced by an eduroam wizard.

> I also am not huge on this "to protect the normal users". Afaik no other distributions do this.

On the contrary, I think most distributions and even upstream projects are slowly but steadily using the systemd hardening features to make the software more secure by default. NixOS is actually not that great on the security side of things, compared to other distributions.

> And none have them have had massive security issues that hacked all of their systems. They have been fine. You are breaking things for real no gain.

Well, the fact that you have never been hacked doesn't mean the vulnerabilities aren't there or can be exploited.

wpa_supplicant is a decades old program, written in a memory unsafe  language performing networking operations as root. Restricting it's attack surface is not useless.
