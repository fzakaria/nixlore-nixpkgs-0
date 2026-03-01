From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Sun, 01 Mar 2026 20:30:30 +0000
Message-ID: <492249.c3980970108@nixpkgs.nixlore.dev>
In-Reply-To: <492249@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#issuecomment-3980970108
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the changes. One minor thing to change:

There must be 1 single commit for adding picoclaw, not 2.

Currently you have the commit introducing it at version 0.1.2, then the bump to 0.2.0. You can actually squash those two commits together so you only have one, introducing it at 0.2.0.
