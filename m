From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] balatro: rename conflicting src attribute
Date: Sun, 23 Aug 2026 15:15:55 +0000
Message-ID: <555316.c5386733166@nixpkgs.nixlore.dev>
In-Reply-To: <555316@nixpkgs.nixlore.dev>
References: <555316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555316#issuecomment-5386733166
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renaming a prop is a breaking change. Anyone who was using the old one will get build failures if you change the derivation under them.
