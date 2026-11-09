From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch on x86_64-linux
Date: Mon, 09 Nov 2026 07:24:40 +0000
Message-ID: <585072.c6734600877@nixpkgs.nixlore.dev>
In-Reply-To: <585072@nixpkgs.nixlore.dev>
References: <585072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585072#issuecomment-6734600877
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems zlib was missing from inputs and buildInputs. After adding it back, it seems to be working.
