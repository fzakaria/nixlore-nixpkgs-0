From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stremio-linux-shell: 1.0.0-beta.13 -> 1.0.2
Date: Mon, 29 Jun 2026 21:36:58 +0000
Message-ID: <534711.c4837288876@nixpkgs.nixlore.dev>
In-Reply-To: <534711@nixpkgs.nixlore.dev>
References: <534711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534711#issuecomment-4837288876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this ok to backport? 

For leaf packages i generally defer to the maintainer on this question. If you think backporting this is beneficial to users on stable, then go ahead. This is an interactive user application as opposed to som some scripted/unattended CI/CLI tool, so the threshold for change in behavior is a lot more lenient
