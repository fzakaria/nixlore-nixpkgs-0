From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: After/Want network-online.target
Date: Thu, 23 Jul 2026 09:15:48 +0000
Message-ID: <544745.c5056611804@nixpkgs.nixlore.dev>
In-Reply-To: <544745@nixpkgs.nixlore.dev>
References: <544745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544745#issuecomment-5056611804
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unfortunately seems to be a bit more tricky given that certain routing daemons which come before network-online might need routinator itself …
