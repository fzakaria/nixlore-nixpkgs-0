From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: Cannot connect to Internet properly
Date: Sun, 21 Dec 2025 14:25:56 +0000
Message-ID: <471899.c3678839701@nixpkgs.nixlore.dev>
In-Reply-To: <471899@nixpkgs.nixlore.dev>
References: <471899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471899#issuecomment-3678839701
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SJ-Fang23 @duwenba, can you try `NIXPKGS_ALLOW_UNFREE=1 nix run github:chillcicada/nixpkgs/fix/wpsoffice-cn#wpsoffice-cn --impure`
