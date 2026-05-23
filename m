From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: modernize, adopt, stop using fuse2
Date: Sat, 23 May 2026 07:29:18 +0000
Message-ID: <523159.c4524620945@nixpkgs.nixlore.dev>
In-Reply-To: <523159@nixpkgs.nixlore.dev>
References: <523159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523159#issuecomment-4524620945
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would it need many changes? As long as we get rid of unmaintained setuid wrapper, kernel is not a high-churn counterparty.
