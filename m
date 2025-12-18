From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-dispatcher: fix cross
Date: Thu, 18 Dec 2025 13:46:55 +0000
Message-ID: <468793.c3670370224@nixpkgs.nixlore.dev>
In-Reply-To: <468793@nixpkgs.nixlore.dev>
References: <468793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468793#issuecomment-3670370224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For cross to fully work, I needed to fix that the wrong makeCWrapper was being used, see #472023
