From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: c-ares support breaks darwin sandbox
Date: Mon, 17 Nov 2025 21:08:22 +0000
Message-ID: <462625.c3543851280@nixpkgs.nixlore.dev>
In-Reply-To: <462625@nixpkgs.nixlore.dev>
References: <462625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462625#issuecomment-3543851280
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this also breaks builds within sandbox on darwin. I think we should just revert it and ask users to enable it if needed
