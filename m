From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Mon, 04 May 2026 09:05:13 +0000
Message-ID: <500035.c4369612112@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4369612112
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A simple check that the copied file has the same size as the original would go a long way in detecting a problem and signalling it to the user.

If you cannot trust the filesystem to accurately report errors (it didn't tell you that it failed to copy the file) why do you trust it to accurately report the file size? To me that would be the same failure mode.
