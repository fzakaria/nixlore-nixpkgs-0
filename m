From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Wed, 12 Nov 2025 19:03:36 +0000
Message-ID: <460892.c3523475884@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3523475884
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern is primarily about bloat as mentioned above, as I've been working to remove lockfiles and large files in general from nixpkgs recently(see my recent PRs), so as long as this is strictly temporary, its fine. But I do not want a lockfile sticking around permanently, as that causes lockfile bloat that makes nixpkgs less accessible for everyone.
