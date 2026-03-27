From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma-login-manager: Sessions are not read/listed correctly
Date: Fri, 27 Mar 2026 11:13:25 +0000
Message-ID: <503852.c4141869536@nixpkgs.nixlore.dev>
In-Reply-To: <503852@nixpkgs.nixlore.dev>
References: <503852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503852#issuecomment-4141869536
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I see what's going on with the non-existing Plasma sessions - they end up in the wrapper because of plasma-workspace dependency. It not finding any _other_ sessions is weird though.
