From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Wed, 16 Sep 2026 01:22:30 +0000
Message-ID: <558981.c5690593954@nixpkgs.nixlore.dev>
In-Reply-To: <558981@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#issuecomment-5690593954
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I believe this causes GNOME at least to notify the user that a printer called `_tmp` was added (and removed without a trace) sometime ~30m after you update. It was quite unexpected and spooked me until I remembered I had started an update and then checked recent nixpkgs commits.
