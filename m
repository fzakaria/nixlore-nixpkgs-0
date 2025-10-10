From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/safeeyes: Fails on start, and refuses to restart
Date: Fri, 10 Oct 2025 10:58:05 +0000
Message-ID: <441562.c3389363176@nixpkgs.nixlore.dev>
In-Reply-To: <441562@nixpkgs.nixlore.dev>
References: <441562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441562#issuecomment-3389363176
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error says `Bad display name ""`. I think the services get started too early. I have experimented with several different changes for `Restart`, `RestartSec`, `requiredBy`, `wantedBy`, `partOf`, etc. I tried [this](https://unix.stackexchange.com/a/397911/67833) but without luck.

I'm happy to open a PR here.
