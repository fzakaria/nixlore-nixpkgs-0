From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.7.2
Date: Mon, 22 Jun 2026 17:12:41 +0000
Message-ID: <534196.c4770917010@nixpkgs.nixlore.dev>
In-Reply-To: <534196@nixpkgs.nixlore.dev>
References: <534196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534196#issuecomment-4770917010
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twoneis what do you think of adding a comment on how to obtain the new version, and/or a check in the custom builder for flutter_webrtc that checks the version against the contents of libwebrtc_version.ini?

I think it would fit well in this PR since it is this version where it was changed.
If you agree but dont have time to make the changes, I could try to figure something out (somewhere within the next 24h probably) and you just incorporate the change.
