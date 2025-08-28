From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Thu, 28 Aug 2025 21:49:41 +0000
Message-ID: <436806.c3235043161@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#issuecomment-3235043161
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also would recommend getting CI green.

It seems like the errors are caused by the Nim lock files. I will attempt to workaround this by turning them into `writeText` derivations.
