From: "averagelevel" <averagelevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sing-box: `services.sing-box.package` tight coupling with service itself may break service functionality
Date: Wed, 11 Mar 2026 06:46:20 +0000
Message-ID: <498735.c4036899652@nixpkgs.nixlore.dev>
In-Reply-To: <498735@nixpkgs.nixlore.dev>
References: <498735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498735#issuecomment-4036899652
X-GitHub-Login: averagelevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we can detect whether a file exists in the package. What changes would you propose?

Perhaps defining it directly within the module would be better? I've defined the entire systemd service in my fork to try and fix this issue, and the current module's dependency on dbus config of package could perhaps be handled the same way.

If you welcome this change, I can submit a pr later. And I'm willing to continue maintaining it :-)

Here is the [link](
https://github.com/averagelevel/nixpkgs/blob/9a1cdb556806033d6185627295e2e4402d3c3e2f/nixos/modules/services/networking/sing-box.nix) of my fork.
