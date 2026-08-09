From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/zoxide: ensure shell init is always added last
Date: Sun, 09 Aug 2026 08:39:56 +0000
Message-ID: <547322.c5230625828@nixpkgs.nixlore.dev>
In-Reply-To: <547322@nixpkgs.nixlore.dev>
References: <547322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547322#issuecomment-5230625828
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it needs to load after starship specifically. mkAfter ensures it will be loaded after starship at the very least.
