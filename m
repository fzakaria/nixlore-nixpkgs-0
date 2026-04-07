From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Tue, 07 Apr 2026 23:29:04 +0000
Message-ID: <498893.c4202797285@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4202797285
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`MIOpenDriver dropout -d 64,32,14,14` works as a repro for the rocrand header error.
