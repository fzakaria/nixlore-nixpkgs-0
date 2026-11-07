From: "ryardley" <ryardley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 13:40:37 +0000
Message-ID: <582838.c6707675079@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6707675079
X-GitHub-Login: ryardley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For folks that don't want to use a [flake](https://codeberg.org/buckley310/brave-browser-nix) and waiting on it to be maintained by someone else or dealing with codeburg outages I ended up doing this which auto-updates to the latest version by using a script to get the latest version and pulls from github: 

https://gist.github.com/ryardley/835a483781f3ba83e10c74617609156d
