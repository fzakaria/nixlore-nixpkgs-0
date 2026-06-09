From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Tue, 09 Jun 2026 12:03:50 +0000
Message-ID: <508042.r4458274529@nixpkgs.nixlore.dev>
In-Reply-To: <508042@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#pullrequestreview-4458274529
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd feel much better about this if we were building the maven package from source, instead of unpacking a compiled `deb` package.

I also think there's a discussion to be had about whether the project's maintenance status is a security/maintenance concern from Nixpkgs perspective. Open to arguments either way.
