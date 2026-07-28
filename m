From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: only put the main binary in bin on linux
Date: Tue, 28 Jul 2026 09:29:01 +0000
Message-ID: <546493.c5102363559@nixpkgs.nixlore.dev>
In-Reply-To: <546493@nixpkgs.nixlore.dev>
References: <546493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546493#issuecomment-5102363559
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, this is a good idea but we can avoid this for all platforms in fact. Take a look here: https://github.com/NixOS/nixpkgs/pull/546603
I've also added an automated update script. There's a newer version so we should see if it works rather soon'ish.
