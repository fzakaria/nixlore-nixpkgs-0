From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Wed, 24 Jun 2026 13:37:54 +0000
Message-ID: <519073.c4789870097@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4789870097
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have same problem, my work around is putting this variable in the env of jellyfin-desktop 
`export QTWEBENGINE_FORCE_USE_GBM=0 `
