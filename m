From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-gateway: 1.4.18 -> 1.5.2
Date: Sun, 19 Apr 2026 14:22:01 +0000
Message-ID: <474726.c4276101158@nixpkgs.nixlore.dev>
In-Reply-To: <474726@nixpkgs.nixlore.dev>
References: <474726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474726#issuecomment-4276101158
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oddlama @PatrickDaG are y'all still maintaining the firezone stack? It seems a number of the components are quite outdated and not receiving the necessary maintenance. That's a bit concerning for a security component.

Yeah this situatoin is a bit unfortunate. We've been trying to update firezone for months now but there is just a lot happening in their backend implementation with unforseeable consequences for us. This has lead multiple times to our draft update PR (https://github.com/oddlama/nixpkgs/tree/update/firezone-server) breaking and delaying the update.

I just talked to @PatrickDaG and the best way forward is probably to remove the provisioning until that part of firezone becomes stable in some years. The rest of the packages and modules are relatively easy to maintain. I'll address this as soon as I can.
