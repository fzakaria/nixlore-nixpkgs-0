From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: link pam only if supported on the host platform
Date: Sun, 02 Aug 2026 13:59:51 +0000
Message-ID: <548150.c5158374603@nixpkgs.nixlore.dev>
In-Reply-To: <548150@nixpkgs.nixlore.dev>
References: <548150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548150#issuecomment-5158374603
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit on its own doesn't change anything, it is one step towards `pkgsStatic.mailutils`. But if you want, while I am here, I can mark `broken = isDarwin`.
