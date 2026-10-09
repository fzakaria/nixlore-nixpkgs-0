From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: build error due to hash mismatch
Date: Fri, 09 Oct 2026 17:54:03 +0000
Message-ID: <571789.c6086329870@nixpkgs.nixlore.dev>
In-Reply-To: <571789@nixpkgs.nixlore.dev>
References: <571789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571789#issuecomment-6086329870
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, it might be quite easy to fix. Seems like this caused it: https://pnpm.io/blog/releases/12.7#--force-keeps-skipping-foreign-optional-dependencies
