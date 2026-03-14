From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Sat, 14 Mar 2026 16:08:38 +0000
Message-ID: <498893.c4060780217@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4060780217
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed an upstream issue for bnorm table schema:

- https://github.com/ROCm/rocm-libraries/issues/5452
