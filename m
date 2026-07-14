From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: fix build failure on aarch64-darwin
Date: Tue, 14 Jul 2026 06:43:01 +0000
Message-ID: <541713.c4966147929@nixpkgs.nixlore.dev>
In-Reply-To: <541713@nixpkgs.nixlore.dev>
References: <541713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541713#issuecomment-4966147929
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, on 26.05 and before, referencing a derivation inside build / install scripts implicitly made them a dependency. I wonder what changed in unstable that this is not the case anymore?
