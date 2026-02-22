From: "crueter" <crueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: General comments
Date: Sun, 22 Feb 2026 18:35:57 +0000
Message-ID: <493088.c3941500636@nixpkgs.nixlore.dev>
In-Reply-To: <493088@nixpkgs.nixlore.dev>
References: <493088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493088#issuecomment-3941500636
X-GitHub-Login: crueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I saw that but forgot to respond x)

As in our [configure script](https://github.com/Eden-CI/Workflow/blob/master/.ci/common/platform.sh), Windows is the only platform that doesn't play well with LTO. Linux and macOS both work fine with it, though it comes at the cost of extra linking time.

Enabling it unconditionally here is totally okay (looks like you caught that I changed it to just `ENABLE_LTO` as well, for 0.2.0+)
