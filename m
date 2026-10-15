From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.sdk_10_0: 10.0.401 -> 10.0.402
Date: Thu, 15 Oct 2026 07:34:32 +0000
Message-ID: <574289.c6186973300@nixpkgs.nixlore.dev>
In-Reply-To: <574289@nixpkgs.nixlore.dev>
References: <574289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574289#issuecomment-6186973300
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing — the 10.0 binary (4xx) and VMR bootstrap (1xx) runtime bumps must land together (combineSdk requires matching runtime versions between bands). Folded into #574264.
