From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/acl: fix postPatch failure
Date: Tue, 10 Nov 2026 21:29:31 +0000
Message-ID: <586406.c6779754998@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406#issuecomment-6779754998
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the cause for the failure is #536757, which has been backported to 26.05.
