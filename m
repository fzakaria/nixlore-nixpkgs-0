From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iosevka: error when trying to build on aarch64-darwin
Date: Mon, 16 Nov 2026 11:24:13 +0000
Message-ID: <532294.c6915059536@nixpkgs.nixlore.dev>
In-Reply-To: <532294@nixpkgs.nixlore.dev>
References: <532294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532294#issuecomment-6915059536
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I do not have a mac to reproduce this. It could be a case of the system running out of resources: the iosevka build is extremely cpu and RAM intensive. Could you try rebuilding with a lower job count?
