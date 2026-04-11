From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: allow user to configure state dir
Date: Sat, 11 Apr 2026 03:00:12 +0000
Message-ID: <486701.c4228004294@nixpkgs.nixlore.dev>
In-Reply-To: <486701@nixpkgs.nixlore.dev>
References: <486701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486701#issuecomment-4228004294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not like that this will make the module rather complicated with many conditions most people cannot even reasonable verify. 

The PR linked above this comment removes DynamcUser which already removes much of the currently required complexity and maybe after that all those things can easily live in a persons own config?
