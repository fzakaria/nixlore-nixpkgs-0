From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: change to global installation
Date: Sun, 10 Aug 2025 12:19:35 +0000
Message-ID: <432510.c3172588803@nixpkgs.nixlore.dev>
In-Reply-To: <432510@nixpkgs.nixlore.dev>
References: <432510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432510#issuecomment-3172588803
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrvsrx #418452 should be adapted to this. The arguments "--dataRoot" and "--configPath" are ignored in global mode, which is forced in global installations. The installation locations also differ.
