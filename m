From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Fri, 13 Nov 2026 12:24:53 +0000
Message-ID: <507233.c6852813526@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6852813526
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `EnableDrDc` fixed the issue for me: https://github.com/NixOS/nixpkgs/pull/587646
