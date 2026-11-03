From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: escape special characters in sudoers commands
Date: Tue, 03 Nov 2026 17:30:28 +0000
Message-ID: <582735.c6610959795@nixpkgs.nixlore.dev>
In-Reply-To: <582735@nixpkgs.nixlore.dev>
References: <582735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582735#issuecomment-6610959795
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, thanks. I'll drop the auto-escaping and document that `,`, `:`, `=` and `\` have to be escaped manually instead.
