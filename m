From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: don't define `passthru.updateScript`
Date: Thu, 22 Jan 2026 19:55:34 +0000
Message-ID: <482782.c3786398091@nixpkgs.nixlore.dev>
In-Reply-To: <482782@nixpkgs.nixlore.dev>
References: <482782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482782#issuecomment-3786398091
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was wondering if it just required us updating the update strategy for generated plugins to use branch strategy?

If the bot started to look into packages without `updateScript`, we should report that `vimPlugins` should be excluded. No way we can handle updates for 1787 auto-generated plugins in separate PRs. And resources used by those lookups should not be wasted on mass-generated stuff; there are better ways to use the electricity
