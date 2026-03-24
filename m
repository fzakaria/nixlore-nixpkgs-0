From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eden: 0.1.1 -> 0.2.0
Date: Tue, 24 Mar 2026 17:26:20 +0000
Message-ID: <501957.c4120035489@nixpkgs.nixlore.dev>
In-Reply-To: <501957@nixpkgs.nixlore.dev>
References: <501957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501957#issuecomment-4120035489
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The updateScript can be simplified as:

This doesn't work, `--subpackage` is used when the derivations share the same source and here they are independent.
