From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Sat, 21 Nov 2026 13:12:25 +0000
Message-ID: <589629.c7063101338@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7063101338
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

someone should make a JITriton patch set

really no need for this to be AOT when we already ship the right triton it needs as a dep of torch which is the only thing that uses this.
