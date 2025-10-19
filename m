From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Sun, 19 Oct 2025 23:26:12 +0000
Message-ID: <451074.c3420051470@nixpkgs.nixlore.dev>
In-Reply-To: <451074@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#issuecomment-3420051470
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think netgen-mesher is mandatory for everyone, hence the netgen-mehser related commit is dropped. Still one can enable it with freecad.customize and manually uncheck 'Legacy Netgen'.
