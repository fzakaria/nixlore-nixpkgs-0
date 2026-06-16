From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib/systems: move kernel configuration out of the platform structure"
Date: Tue, 16 Jun 2026 05:21:40 +0000
Message-ID: <532148.c4715248214@nixpkgs.nixlore.dev>
In-Reply-To: <532148@nixpkgs.nixlore.dev>
References: <532148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532148#issuecomment-4715248214
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be safe enough as long as no one tries to build a kernel for an obscure target using a platform elaborated by a newer nixpkgs and kernel config from an older one, which seems _extremely_ unlikely.
