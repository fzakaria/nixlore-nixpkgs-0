From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: Add mainProgram
Date: Wed, 30 Jul 2025 07:15:53 +0000
Message-ID: <429533.c3135131175@nixpkgs.nixlore.dev>
In-Reply-To: <429533@nixpkgs.nixlore.dev>
References: <429533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429533#issuecomment-3135131175
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I must look like a right idiot. It's a python 3 library, the binaries i saw were just the wrappers and that confused me. They do all have different actions. The main reason I suggested adding this is because the most common use I have for udiskie is to run the tray icon, however this may not be the case for everyone. Might be a useless MR then, I'm not sure. The mount and unmount options are provided by udisksctl in udisks, but that by no means would impact whether people use the udiskie mount and unmount binaries.
