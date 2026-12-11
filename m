From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nettle: point attr to nettle 4.x
Date: Fri, 11 Dec 2026 06:22:56 +0000
Message-ID: <598990.c7612064995@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990#issuecomment-7612064995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211062256.B4h5S1fkExiMr6OenBfGxZIXyuslCkiLr5kLzpiHzuI@z>

Nit: do we need to define the `nettle_4` attribute?  It's unused and I fail to see its future use case; we'd be removing it soon?  (at least after `nettle_3` isn't needed anymore)
