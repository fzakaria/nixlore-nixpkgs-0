From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-store-veritysetup-generator: 1.0.1 -> 1.1.0
Date: Fri, 11 Sep 2026 11:30:04 +0000
Message-ID: <561977.c5633764566@nixpkgs.nixlore.dev>
In-Reply-To: <561977@nixpkgs.nixlore.dev>
References: <561977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561977#issuecomment-5633764566
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only sort of "breaking" change is that you now need to setup SYSTEMD_VERITYSETUP_PATH as an environment variable for the generator in the initrd. This is done by the module. You can just copy those changes. Otherwise everything should work as before.
