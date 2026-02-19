From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Thu, 19 Feb 2026 13:58:49 +0000
Message-ID: <487390.c3927483257@nixpkgs.nixlore.dev>
In-Reply-To: <487390@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#issuecomment-3927483257
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ty for warning. If you dont need the python provider,  you can disable it via `withPython3 = false` until it gets fixed. Actually I think we should change all the providers default to false.
