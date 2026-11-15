From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Sun, 15 Nov 2026 16:41:38 +0000
Message-ID: <587727.c6897804150@nixpkgs.nixlore.dev>
In-Reply-To: <587727@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#issuecomment-6897804150
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nadim147c Finally, sorry, `"${jre}/lib/openjdk/lib"` got left out, can you remove it? It is a line (line 41) in `buildInputs`. It evaluates to a non-existent directory. I've built it locally, and after this change, this is good to go.
