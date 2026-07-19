From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Drop pidfile
Date: Sun, 19 Jul 2026 01:13:59 +0000
Message-ID: <542469.c5013638968@nixpkgs.nixlore.dev>
In-Reply-To: <542469@nixpkgs.nixlore.dev>
References: <542469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542469#issuecomment-5013638968
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the `-P` flag didn't cause any issues and no pidfile was created (like somewhere in a default path). So I think it's not needed. Adjusted the patch accordingly.
