From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.celery
Date: Tue, 05 May 2026 08:47:31 +0000
Message-ID: <516582.c4377774120@nixpkgs.nixlore.dev>
In-Reply-To: <516582@nixpkgs.nixlore.dev>
References: <516582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516582#issuecomment-4377774120
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure looks similar to https://github.com/NixOS/nixpkgs/issues/514421 which was resolved by restarting the job in hydra. This failure is also only happening on x86_64-linux, no other platform is affected.
