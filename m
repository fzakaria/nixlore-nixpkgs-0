From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: stuck at installing update with openasar enabled
Date: Wed, 13 May 2026 17:43:20 +0000
Message-ID: <515106.c4443764599@nixpkgs.nixlore.dev>
In-Reply-To: <515106@nixpkgs.nixlore.dev>
References: <515106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515106#issuecomment-4443764599
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, just tested and still seems bugged? just me?

edit: no, problem on my end with how i was using equicord through UPDATER_ENDPOINT
editedit: not that either actually, seems to randomly work then fail

more edit:

got it to work with my PR above as well as adding `SKIP_HOST_UPDATE` and `SKIP_MODULE_UPDATE` both to true in discord `settings.json`
