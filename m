From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: support EROFS store image compression
Date: Mon, 09 Nov 2026 23:47:33 +0000
Message-ID: <583821.c6754602378@nixpkgs.nixlore.dev>
In-Reply-To: <583821@nixpkgs.nixlore.dev>
References: <583821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583821#issuecomment-6754602378
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case for this optimization? If it's linux builders for macOS (since you mentioned vzvm), this seems like relatively minor savings (400MB disk space at peak for a builder that routinely grows to like 40GB or more).

Or are you envisioning this being useful elsewhere?
