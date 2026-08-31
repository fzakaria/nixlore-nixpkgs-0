From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: resolve transitive dependencies correctly
Date: Mon, 31 Aug 2026 20:49:17 +0000
Message-ID: <558476.c5484370452@nixpkgs.nixlore.dev>
In-Reply-To: <558476@nixpkgs.nixlore.dev>
References: <558476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558476#issuecomment-5484370452
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah thanks for proposing a fix regardless! Im sorry this bug was there for this long... fwiw this was initially not an issue but then I thought propagatedBuildInputs would just work, which turns out that there's some hidden semantics, well
