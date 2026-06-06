From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 2.1.0 -> 2.1.1
Date: Sat, 06 Jun 2026 18:47:30 +0000
Message-ID: <528765.c4640012812@nixpkgs.nixlore.dev>
In-Reply-To: <528765@nixpkgs.nixlore.dev>
References: <528765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528765#issuecomment-4640012812
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does darwin even try to build?

As far as I understand, all merge requests get both `rebuild-linux` and `rebuild-darwin` - in this case it's `rebuild-darwin: 0`, so it correctly shows that this merge request causes zero rebuilds for Mac.
