From: "meir" <meir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stremio-linux-shell: Crash due to failure to create mpv: null
Date: Mon, 21 Sep 2026 05:53:05 +0000
Message-ID: <564537.c5756003622@nixpkgs.nixlore.dev>
In-Reply-To: <564537@nixpkgs.nixlore.dev>
References: <564537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564537#issuecomment-5756003622
X-GitHub-Login: meir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LC_ALL` was set indeed, running stremio as `LC_ALL= stremio` does run correctly.
Shouldn't the wrapper also include this behaviour then?
