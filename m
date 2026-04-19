From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: use -std=gnu17
Date: Sun, 19 Apr 2026 15:17:55 +0000
Message-ID: <511387.c4276200547@nixpkgs.nixlore.dev>
In-Reply-To: <511387@nixpkgs.nixlore.dev>
References: <511387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511387#issuecomment-4276200547
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current staging-next is already pretty far on linux. Can you only apply this flag if cc is clang?

Edit: And then make it unconditional in https://github.com/NixOS/nixpkgs/pull/511383.
