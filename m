From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrocket: 23.09 -> 24.12
Date: Tue, 10 Nov 2026 18:55:53 +0000
Message-ID: <577876.c6776366635@nixpkgs.nixlore.dev>
In-Reply-To: <577876@nixpkgs.nixlore.dev>
References: <577876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577876#issuecomment-6776366635
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, since we're no longer using the jogl defined in the original build you should regenerate the `deps.json` file to remove jogl from it.
