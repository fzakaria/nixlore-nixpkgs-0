From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: Contains x86_64-linux binaries on aarch64-linux
Date: Sun, 03 Aug 2025 14:47:34 +0000
Message-ID: <430486.c3148473091@nixpkgs.nixlore.dev>
In-Reply-To: <430486@nixpkgs.nixlore.dev>
References: <430486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430486#issuecomment-3148473091
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might take a look in future at the work required to compile these SDK components from source, instead of relying on Google's binaries.

I really like this idea, since I like Nix to be able to build all the caches by itself. But, do we need to clone AOSP in Nix pipeline to build SDK from source? AOSP is huge and building it in pipeline would be costly. Do you think we can manage to only clone needed parts of the source?
