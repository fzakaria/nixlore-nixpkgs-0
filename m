From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_25-ea: init at 25-ea-32
Date: Mon, 04 Aug 2025 03:08:38 +0000
Message-ID: <430508.c3148995449@nixpkgs.nixlore.dev>
In-Reply-To: <430508@nixpkgs.nixlore.dev>
References: <430508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430508#issuecomment-3148995449
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `autoPatchelfIgnoreMissingDeps = [ "*" ];`  makes it work: 9e52b39c8487b1a66b5f9155a9b005f89e05c24a

I know this is just a workaround, but I have now tested this package on x86_64-linux, aarch64-linux, and aarch64-darwin
