From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Sat, 18 Jul 2026 22:06:39 +0000
Message-ID: <524417.c5013106366@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-5013106366
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to use `${placeholder "out"}`. It gets replaced with actual output path at some stage. I am not sure with exactly stage, but it should work.
