From: "eiskasten" <eiskasten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Add renewal fail config option
Date: Wed, 19 Aug 2026 06:53:45 +0000
Message-ID: <553704.c5338599900@nixpkgs.nixlore.dev>
In-Reply-To: <553704@nixpkgs.nixlore.dev>
References: <553704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553704#issuecomment-5338599900
X-GitHub-Login: eiskasten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw. this also fixes the issue that it won't retry on a failure at all since the service currently only sets `RestartSec` but not `Restart`
