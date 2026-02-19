From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/scanservjs: settings (host/port) ignored in v3.0.4
Date: Thu, 19 Feb 2026 19:08:26 +0000
Message-ID: <475043.c3929345353@nixpkgs.nixlore.dev>
In-Reply-To: <475043@nixpkgs.nixlore.dev>
References: <475043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475043#issuecomment-3929345353
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look. I think the issue is that it only runs the backend without the bundled frontend. I'll take a look later today and try to fix it.
