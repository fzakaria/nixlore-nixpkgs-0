From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: package abandoned by upstream
Date: Sat, 21 Feb 2026 14:38:44 +0000
Message-ID: <490996.c3938887773@nixpkgs.nixlore.dev>
In-Reply-To: <490996@nixpkgs.nixlore.dev>
References: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-3938887773
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse you actually can with `garage key import`: https://github.com/NixOS/nixpkgs/pull/492794/changes#diff-2f24ecaad530ba70a2ba66715f035404d947fc5112fcc86c6801cca89c01cfafR146

Yes, not in the configuration itself, but that way you can generate a keypair up-front, configure the service you're testing accordingly, start garage before the other VMs and import the key.
