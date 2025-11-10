From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fan2go: 0.10.0 -> 0.11.1
Date: Mon, 10 Nov 2025 02:51:41 +0000
Message-ID: <460051.c3509204662@nixpkgs.nixlore.dev>
In-Reply-To: <460051@nixpkgs.nixlore.dev>
References: <460051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460051#issuecomment-3509204662
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening this! I can confirm that it builds and runs on my system. It looks like this switches things to the `build-no-nvml` target though? I'm not able to test whether this could result in any difference in functionality because I don't have an Nvidia GPU... I assume you switched it due to some issue with the normal `build` target?
