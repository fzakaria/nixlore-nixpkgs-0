From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: do not set server_host by default
Date: Tue, 16 Dec 2025 12:04:34 +0000
Message-ID: <469704.c3660188423@nixpkgs.nixlore.dev>
In-Reply-To: <469704@nixpkgs.nixlore.dev>
References: <469704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469704#issuecomment-3660188423
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I totally agree. How does formats.yaml handle null values? If it simply doesn't set those keys, then we can just change the default to null.

Thats a great idea, setting the value to null appears to work as you suggested.

Im slightly in favour of stopping to advertise the option wholly since it appears to be at least unwanted since the deprecation has not be reversed [yet](https://github.com/home-assistant/core/issues/157961), but am also happy with this solution for now
