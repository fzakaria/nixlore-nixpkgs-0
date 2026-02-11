From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 11 Feb 2026 06:42:27 +0000
Message-ID: <483099.c3882636991@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3882636991
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, congrats! Were you aware that Zotero 7 was already buildable from source using Nix in: https://github.com/camillemndn/zotero-nix or did you have to start from scratch?

This looks good to me 😊 except maybe the update script which assumes that all latest versions of each dependencies are compatible with each other, you could use something like mine if you want.
