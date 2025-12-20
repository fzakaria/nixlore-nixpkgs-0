From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Sat, 20 Dec 2025 10:18:46 +0000
Message-ID: <472492.c3677696656@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3677696656
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replaceDependencies also uses IFD wich is not great in general and undesirable in many cases.
