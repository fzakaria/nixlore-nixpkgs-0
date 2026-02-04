From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] COSMIC stable 1.0.5
Date: Wed, 04 Feb 2026 18:30:49 +0000
Message-ID: <486901.c3849079604@nixpkgs.nixlore.dev>
In-Reply-To: <486901@nixpkgs.nixlore.dev>
References: <486901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486901#issuecomment-3849079604
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefossguy should we also patch the `SSH_AUTH_SOCK` variable in this PR? As per your comment [here](https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3749901591), it will get an incorrect value (since https://github.com/pop-os/cosmic-session/pull/180 is part of cosmic stable 1.0.5) if we do not patch it.
