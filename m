From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-sso: init at 0.8.1-unstable-2023-08-22
Date: Thu, 23 Oct 2025 19:15:47 +0000
Message-ID: <453374.c3438718552@nixpkgs.nixlore.dev>
In-Reply-To: <453374@nixpkgs.nixlore.dev>
References: <453374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453374#issuecomment-3438718552
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if we want this, It seems to be unmaintained since at least 2 years

Honestly, i really require this software to connect to my uni VPN (they recommend this repo).
Since this is so important to me, I am currently working on my own fork with completely revamped nix build/flake (done), switch to UV (in progress), cleaning up old holdovers from python <10 (in progress) and other cleanup.

This is just here to get a working version on nixpkgs with the least amount of effort.

The is a working fork (https://github.com/PrestonHager/openconnect-sso). But his liberalness with the use of AI (and him leaving a dangling poetry lock) scares the living shit out of me due to the sensetiveness of the data processed.
