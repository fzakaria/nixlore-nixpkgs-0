From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-sso: init at 0.8.1-unstable-2023-08-22
Date: Thu, 23 Oct 2025 20:27:31 +0000
Message-ID: <453374.c3439009062@nixpkgs.nixlore.dev>
In-Reply-To: <453374@nixpkgs.nixlore.dev>
References: <453374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453374#issuecomment-3439009062
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have to agree with @SuperSandro2000 , it is not really viable to move the maintenance load into nixpkgs. We will not really be able to keep the patches updated especially the one patching the whole set of deps.

Oh, don't get me wrong, I don't plan to keep the patches here. My current plan is to get a clean fork going in a new repo and removing the downstream patches.

My plan was to get a functioning version of the package up in order for others to be able to use it as soon as possible. I am pretty sure a lot of nixos users in organisations that require SSO login with AnyConnect including my uni.
