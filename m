From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Tue, 07 Jul 2026 17:35:16 +0000
Message-ID: <539305.c4906697479@nixpkgs.nixlore.dev>
In-Reply-To: <539305@nixpkgs.nixlore.dev>
References: <539305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539305#issuecomment-4906697479
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is thogether with the module change this breaks user overlays (renders them ineffective)
