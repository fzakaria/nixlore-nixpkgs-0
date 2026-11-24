From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: enable signature inspection
Date: Tue, 24 Nov 2026 17:13:25 +0000
Message-ID: <592642.c7138871323@nixpkgs.nixlore.dev>
In-Reply-To: <592642@nixpkgs.nixlore.dev>
References: <592642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592642#issuecomment-7138871323
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't spot the existing bump in staging. Will check if this is still required.

**edit**: yes it is still required. The bump (#525525) only changed the version and build instructions but still excludes `openssl`.
