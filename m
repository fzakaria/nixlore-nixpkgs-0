From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glim: init at 0.2.1
Date: Mon, 08 Sep 2025 03:08:48 +0000
Message-ID: <439631.c3264424452@nixpkgs.nixlore.dev>
In-Reply-To: <439631@nixpkgs.nixlore.dev>
References: <439631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439631#issuecomment-3264424452
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It passed on ofborg so I wouldn't worry about it. My guess is local networking needs to be enabled to build in the sandbox. 
https://github.com/NixOS/nixpkgs/pull/439631/checks?check_run_id=49788206624

So `__darwinAllowLocalNetworking` is my guess.
