From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add integration test for verifying that cryptsetup luksSuspend correctly wipes the volume key from memory
Date: Thu, 18 Jun 2026 05:08:21 +0000
Message-ID: <532499.c4738224435@nixpkgs.nixlore.dev>
In-Reply-To: <532499@nixpkgs.nixlore.dev>
References: <532499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532499#issuecomment-4738224435
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the force-push from just a moment ago, I extended the test to not only cover the cryptsetup CLI case, but also the (more common) case where the LUKS volume is opened by systemd.
