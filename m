From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: package abandoned by upstream
Date: Mon, 13 Apr 2026 17:27:36 +0000
Message-ID: <490996.c4238356455@nixpkgs.nixlore.dev>
In-Reply-To: <490996@nixpkgs.nixlore.dev>
References: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-4238356455
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For incus, if we're the last user in nixpkgs, could we effectively "vendor" it at the nix level, move the current nix code for minio into the incus directory? Not ideal but perhaps tidier than any of the alternatives.
