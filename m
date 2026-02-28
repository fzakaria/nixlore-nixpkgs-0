From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 15:12:58 +0000
Message-ID: <487944.r3870478368@nixpkgs.nixlore.dev>
In-Reply-To: <487944@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#pullrequestreview-3870478368
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't yet have a strong opinion on whether this justifies the performance cost, but I've given the impl a quick once-over:
