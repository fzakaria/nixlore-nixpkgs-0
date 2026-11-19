From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fix python path for userscripts (for structuredAttrs)
Date: Thu, 19 Nov 2026 22:35:09 +0000
Message-ID: <590637.c7024122256@nixpkgs.nixlore.dev>
In-Reply-To: <590637@nixpkgs.nixlore.dev>
References: <590637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590637#issuecomment-7024122256
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it, other packages might have the same unquoted `$propagatedBuildInputs` issue since the structuredAttrs change, but I didn't check.
