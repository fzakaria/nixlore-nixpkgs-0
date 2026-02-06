From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] COSMIC stable 1.0.5
Date: Fri, 06 Feb 2026 06:57:09 +0000
Message-ID: <486901.c3858404180@nixpkgs.nixlore.dev>
In-Reply-To: <486901@nixpkgs.nixlore.dev>
References: <486901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486901#issuecomment-3858404180
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefossguy should we also patch the `SSH_AUTH_SOCK` variable in this PR? As per your comment [here](https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3749901591), it will get an incorrect value (since [pop-os/cosmic-session#180](https://github.com/pop-os/cosmic-session/pull/180) is part of cosmic stable 1.0.5) if we do not patch it.

The fix for correctly setting `SSH_AUTH_SOCK` was merged in https://github.com/pop-os/cosmic-session/pull/181 and is part of `epoch-1.0.4`, so we don't need to do anything :)
