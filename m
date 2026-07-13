From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Mon, 13 Jul 2026 12:45:12 +0000
Message-ID: <541414.c4958076716@nixpkgs.nixlore.dev>
In-Reply-To: <541414@nixpkgs.nixlore.dev>
References: <541414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541414#issuecomment-4958076716
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. This comes from the most recent staging-next merge (#535855). We will need at least https://github.com/sagemath/sage/pull/42465, and likely other patches too. I will submit a PR soon.
