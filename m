From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yb: 0.4.2 -> 0.5.2
Date: Sat, 10 Oct 2026 07:11:24 +0000
Message-ID: <572336.c6094992178@nixpkgs.nixlore.dev>
In-Reply-To: <572336@nixpkgs.nixlore.dev>
References: <572336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572336#issuecomment-6094992178
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage @SuperSandro2000 this implements your suggestions from #514826 (default build phases, no find for the test binaries). It also fixes the VM test, whose PIV tests had been skipping silently.
