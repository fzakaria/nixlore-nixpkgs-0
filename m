From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 19:38:51 +0000
Message-ID: <487045.c3865157793@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865157793
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, what I want is to have options like `programs.steam.extraEnv`, and then the Millennium module can just set that.

@K900 Is that usually how things that inject functionality into another package are set up? Millennium isn't really its own program; like vencord does with discord, it gets integrated into steam so that whenever steam is launched, millennium's functionality gets injected. I don't think making it its own `programs.millennium` module really makes sense, as it directly modifies the functionality of steam, and doesn't exist outside of it as a separate program.
