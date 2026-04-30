From: "LeateWonceslace" <LeateWonceslace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam missing Library: Persists through NixOS re-installation.
Date: Thu, 30 Apr 2026 16:58:54 +0000
Message-ID: <514891.c4354472218@nixpkgs.nixlore.dev>
In-Reply-To: <514891@nixpkgs.nixlore.dev>
References: <514891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514891#issuecomment-4354472218
X-GitHub-Login: LeateWonceslace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue. When I was removing data for Steam from my Home folder backup I missed files in .local/share/

After moving these to a different folder, Steam was able to launch.

Thank you for the assistance.
