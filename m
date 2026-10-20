From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plover_5: simplify qt6 overriding
Date: Tue, 20 Oct 2026 13:41:32 +0000
Message-ID: <576241.r5585863236@nixpkgs.nixlore.dev>
In-Reply-To: <576241@nixpkgs.nixlore.dev>
References: <576241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576241#pullrequestreview-5585863236
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not a huge fan of this. The reason I did it this way is because it's really annoying to override individual packages inside a package set inside an `.override`, whereas it's a lot easier to be able to `inherit (updated package set) each individual package` if necessary (like here).
