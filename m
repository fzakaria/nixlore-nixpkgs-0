From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: switch back to llvm_21 for aarch64-darwin
Date: Thu, 11 Dec 2025 15:30:45 +0000
Message-ID: <462094.c3642477370@nixpkgs.nixlore.dev>
In-Reply-To: <462094@nixpkgs.nixlore.dev>
References: <462094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462094#issuecomment-3642477370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it requires LLVM 21.1.6 and master only has 21.1.2. This is not due to rebuild count, but to make the application happen automatically once staging hits master.
