From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modular-services: reload/restart on `configData` change
Date: Fri, 21 Aug 2026 15:57:44 +0000
Message-ID: <518717.c5372213033@nixpkgs.nixlore.dev>
In-Reply-To: <518717@nixpkgs.nixlore.dev>
References: <518717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518717#issuecomment-5372213033
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe this is too tightly coupled to systemd - we should consider moving logic like this to @eveeifyeve's service manager abstractions instead
