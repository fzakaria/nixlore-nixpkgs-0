From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: Infinite Crash loop
Date: Sun, 29 Mar 2026 02:09:28 +0000
Message-ID: <502836.c4149236559@nixpkgs.nixlore.dev>
In-Reply-To: <502836@nixpkgs.nixlore.dev>
References: <502836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502836#issuecomment-4149236559
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI workaround is to set `services.syncthing.settings.options.listenAddresses = [ "tcp" ];` if you use it as a system service
