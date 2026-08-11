From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 2.1.1 -> 2.2.1
Date: Tue, 11 Aug 2026 17:11:55 +0000
Message-ID: <545464.c5256392279@nixpkgs.nixlore.dev>
In-Reply-To: <545464@nixpkgs.nixlore.dev>
References: <545464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545464#issuecomment-5256392279
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable, but I'm not a maintainer. @Patryk27: I think you can just do that by applying the backport 26.05 label, right?

pCloud being a leaf package might be a good candidate to always to backports, at least for the simple bumps.
