From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for NixOS tests breakage after Dovecot 2.4/config changes
Date: Mon, 20 Apr 2026 14:50:47 +0000
Message-ID: <509564.c4281855003@nixpkgs.nixlore.dev>
In-Reply-To: <509564@nixpkgs.nixlore.dev>
References: <509564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509564#issuecomment-4281855003
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update broke my setup because of the config fork that decides between 2.3 and 2.4.
My config is older, so it defaulted to 2.3, but my setup uses pigeonhole, which was independently updated as a package and now builds against dovecot 2.4.
So my existing config does not work anymore because my 2.3 setup fails on startup with symbol loading errors because pigeonhole expects 2.4 now.
