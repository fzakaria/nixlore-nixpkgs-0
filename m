From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parca-agent: 0.39.1 -> 0.39.2
Date: Tue, 22 Jul 2025 09:54:41 +0000
Message-ID: <427403.c3101953203@nixpkgs.nixlore.dev>
In-Reply-To: <427403@nixpkgs.nixlore.dev>
References: <427403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427403#issuecomment-3101953203
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I think you can switch `buildGoModule rec {` to `buildGoModule (finalAttrs: {`

Best Regards
