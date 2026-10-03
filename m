From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: 8.0.4 -> 8.1.0
Date: Sat, 03 Oct 2026 16:02:53 +0000
Message-ID: <568847.c5970861148@nixpkgs.nixlore.dev>
In-Reply-To: <568847@nixpkgs.nixlore.dev>
References: <568847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568847#issuecomment-5970861148
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This built fine but the binary failed at runtime with a missing `libevdev.so.2` dependency. Fixed and superseded by #569882.
