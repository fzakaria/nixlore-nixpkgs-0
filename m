From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: Build Failures
Date: Sat, 15 Nov 2025 23:45:39 +0000
Message-ID: <461961.c3537104682@nixpkgs.nixlore.dev>
In-Reply-To: <461961@nixpkgs.nixlore.dev>
References: <461961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461961#issuecomment-3537104682
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mongodb needs a lot of ram to build and can easily OOM.

If you just need it for unifi, you can try `services.unifi.mongodbPackage = pkgs.mongodb-ce;` which pulls the mongodb 8 binary instead.
