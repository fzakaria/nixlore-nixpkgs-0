From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix openssl command
Date: Mon, 23 Feb 2026 22:48:31 +0000
Message-ID: <493440.c3947773338@nixpkgs.nixlore.dev>
In-Reply-To: <493440@nixpkgs.nixlore.dev>
References: <493440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493440#issuecomment-3947773338
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this again, I'm not actually sure now :facepalm: I thought I read somewhere that it must be 32 characters, but it seems like there isn't a specific length requirement (the previously hard-coded secret was 20 characters).
