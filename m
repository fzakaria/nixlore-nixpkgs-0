From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modular services: porting legacy modules consisting of multiple services
Date: Thu, 19 Feb 2026 13:29:59 +0000
Message-ID: <490688.c3927328675@nixpkgs.nixlore.dev>
In-Reply-To: <490688@nixpkgs.nixlore.dev>
References: <490688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490688#issuecomment-3927328675
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a way to map from traditional to modular services would be maintaining the old cross-service option set to coordinate what each of them need and instantiate the modular services.
that might make for lower-hanging fruit for compatibility, though eventually supporting a distributed setting could require contracts still.
