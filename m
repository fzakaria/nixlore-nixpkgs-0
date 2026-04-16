From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 13:37:39 +0000
Message-ID: <510468.c4260484356@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#issuecomment-4260484356
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just replace all ,HEAD, with ,,. Those meant the same thing before this PR. I would actually consider this as a bug, script always adds HEAD when adding a plugin

I confirm this is a bug/not intended so feel free to fix it. Haven't reviewd the code but I agree with the objective even though this might come at odds with current neovim ecosystem culture.
