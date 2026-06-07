From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: Failed to create EGL display
Date: Sun, 07 Jun 2026 00:14:31 +0000
Message-ID: <528962.c4640870412@nixpkgs.nixlore.dev>
In-Reply-To: <528962@nixpkgs.nixlore.dev>
References: <528962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528962#issuecomment-4640870412
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you read the error messages, and did you read https://ghostty.org/docs/help/gtk-opengl-context?

Ghostty (esp more recent versions) requires a higher level of OpenGL support and a lot of older hardware doesn't provide new enough OpenGL. It can also be affected by driver versions.
