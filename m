From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Fri, 06 Nov 2026 21:55:26 +0000
Message-ID: <582477.c6696827680@nixpkgs.nixlore.dev>
In-Reply-To: <582477@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#issuecomment-6696827680
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries!

Regarding the Go ldflags, I would suggest removing both `-s` and `-w`, but I understand that closure size is a valid concern. My main point is the one expressed in the discourse thread i linked: `dontStrip` will not produce an unstripped binary if those flags are set. On the other hand, lots of packages do this and I am not aware of any strict rules about it.
