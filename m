From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ptouch-driver: wrong values in generated PPDs
Date: Mon, 08 Sep 2025 14:46:49 +0000
Message-ID: <439287.c3266679243@nixpkgs.nixlore.dev>
In-Reply-To: <439287@nixpkgs.nixlore.dev>
References: <439287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439287#issuecomment-3266679243
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like an upstream error with either `philpem/printer-driver-ptouch` or `OpenPrinting/foomatic-db-engine`. I will implement the `nix-update-script` to automatically update once the changes are fixed upstream and a new release is created. Otherwise, I'm up for other suggestions on how to fix this.
