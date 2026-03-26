From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Thu, 26 Mar 2026 08:18:38 +0000
Message-ID: <428353.c4132589337@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-4132589337
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last I tried this the systemd session handling was broken by the generated wrapper (which is inherited from the old packaging code).

The problem was iirc that the wrapper started it's own dbus instead of relying on the systemd session.
While you could log in just fine and launch applications anything that depended on the systemd user session was broken.

In any case I'm closing this. Someone else who is interested can reopen it against current nixpkgs master.
