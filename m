From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamspeak3: qtwebengine-5.15.19 is insecure, unmaintained
Date: Thu, 04 Sep 2025 04:22:05 +0000
Message-ID: <440030.c3251778401@nixpkgs.nixlore.dev>
In-Reply-To: <440030@nixpkgs.nixlore.dev>
References: <440030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440030#issuecomment-3251778401
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes are required upstream for this to not be marked as insecure. To allow the system upgrade follow:

[nixpkgs.config.permittedInsecurePackages](https://nixos.org/manual/nixpkgs/stable/#sec-allow-insecure)
