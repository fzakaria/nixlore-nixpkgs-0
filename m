From: "aarontrom" <aarontrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/snipe-it: Permission denied: '/run/keys/snipe-it/appkey' when setting up snipe-it
Date: Fri, 20 Mar 2026 10:36:43 +0000
Message-ID: <501276.c4097132256@nixpkgs.nixlore.dev>
In-Reply-To: <501276@nixpkgs.nixlore.dev>
References: <501276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501276#issuecomment-4097132256
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, it also says that Once one [downloaded Snipe-IT](https://snipe-it.readme.io/docs/downloading), set up the [Configuration](https://snipe-it.readme.io/docs/configuration) in the .env file, and [installed Dependencies](https://snipe-it.readme.io/docs/install-dependencies), one needs to [set an app key](https://snipe-it.readme.io/docs/generate-your-app-key) running this command `php artisan key:generate`. 

How does that work in NixOS?
I thought according to [search.nixos.org](https://search.nixos.org/options?channel=unstable&query=services.snipe-it.appkey&show=services.snipe-it.appKeyFile) one can set it manually under that path `/run/keys/snipe-it/appkey`
