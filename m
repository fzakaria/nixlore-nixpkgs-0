From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: set pname and version
Date: Thu, 02 Oct 2025 19:51:07 +0000
Message-ID: <448051.c3362709919@nixpkgs.nixlore.dev>
In-Reply-To: <448051@nixpkgs.nixlore.dev>
References: <448051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448051#issuecomment-3362709919
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Seems like it was implemented in https://github.com/NixOS/nixpkgs/commit/6fd3990534fa4d69c945217a8faa948e1e742e53

The derivation in question predates this change, which is why it was setting `name` instead of `pname` and `version`. I think this is a good change
