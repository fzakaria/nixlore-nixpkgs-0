From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Thu, 27 Aug 2026 20:16:25 +0000
Message-ID: <488785.c5444717674@nixpkgs.nixlore.dev>
In-Reply-To: <488785@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#issuecomment-5444717674
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin it is case insensitive, so I think we should skip the installPhase for darwin.
