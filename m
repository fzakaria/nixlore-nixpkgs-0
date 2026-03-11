From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sing-box: `services.sing-box.package` tight coupling with service itself may break service functionality
Date: Wed, 11 Mar 2026 06:54:52 +0000
Message-ID: <498735.c4036931880@nixpkgs.nixlore.dev>
In-Reply-To: <498735@nixpkgs.nixlore.dev>
References: <498735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498735#issuecomment-4036931880
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good idea to duplicate as it will require us to sync whenever upstream changes service definition.  If you have special use cases I think it may be better for you to define the service yourselves.
