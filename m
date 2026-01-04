From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ytdl-sub: ProtectSystem is set to strict and output paths cannot be defined as writable
Date: Sun, 04 Jan 2026 18:32:01 +0000
Message-ID: <476915.c3708317372@nixpkgs.nixlore.dev>
In-Reply-To: <476915@nixpkgs.nixlore.dev>
References: <476915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476915#issuecomment-3708317372
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a `readWritePaths` option in #476921. Would be great if you could test if this works for you @trettstadt
