From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends-1.4.0: hang on lt-scanimage: trying to stop scanner
Date: Mon, 11 Aug 2025 19:12:46 +0000
Message-ID: <431528.c3176488644@nixpkgs.nixlore.dev>
In-Reply-To: <431528@nixpkgs.nixlore.dev>
References: <431528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431528#issuecomment-3176488644
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sane-backends is cached in both 59ca61e5a844a0c35cdc272bc671c5d9b6840741 and c2ae88e026f9525daf89587f3cbee584b92b6134 so it's puzzling. I would need reproducer: a commit of nixpkgs where `nix-build -A sane-backends` fails with this hang.

Anyway I see that https://github.com/NixOS/nixpkgs/pull/432780 claims to fix a very close issue, does it help?
