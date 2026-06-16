From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s6: s6-log: fatal: unable to iopause: Invalid argument (macOS)
Date: Tue, 16 Jun 2026 12:06:15 +0000
Message-ID: <529958.c4718537816@nixpkgs.nixlore.dev>
In-Reply-To: <529958@nixpkgs.nixlore.dev>
References: <529958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529958#issuecomment-4718537816
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.  Perhaps you could bisect s6 by overriding its source to point to a git checkout?
