From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdb: 0.75 -> 20251021, modernize
Date: Mon, 06 Apr 2026 05:22:17 +0000
Message-ID: <504781.c4190479691@nixpkgs.nixlore.dev>
In-Reply-To: <504781@nixpkgs.nixlore.dev>
References: <504781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504781#issuecomment-4190479691
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. The bundled configure script isn't happy with the options added by enabling multi output. So I reverted back to manually write `conf-home` file.
