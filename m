From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: VBoxManage list subcommands "hostonlyifs" and "bridgeifs" do not work
Date: Wed, 10 Dec 2025 10:46:17 +0000
Message-ID: <462312.c3636467944@nixpkgs.nixlore.dev>
In-Reply-To: <462312@nixpkgs.nixlore.dev>
References: <462312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462312#issuecomment-3636467944
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing that you're using the KVM backend, where the advanced networking features are not available. Does this also happen without `enableKvm = true;`?
