From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Mon, 27 Apr 2026 12:32:30 +0000
Message-ID: <513522.c4326980820@nixpkgs.nixlore.dev>
In-Reply-To: <513522@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#issuecomment-4326980820
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just add `inherit (fcitx5.meta) platforms;` to the meta section

can't review build and install phases tho, as I'm not familiar with fcitx, so I'll leave it to those with more experience
