From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot: No GSettings schemas are installed on the system
Date: Wed, 24 Dec 2025 06:56:11 +0000
Message-ID: <471817.c3688874679@nixpkgs.nixlore.dev>
In-Reply-To: <471817@nixpkgs.nixlore.dev>
References: <471817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471817#issuecomment-3688874679
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, related to FreeCAD, it seems I am seeing the same issues as in #467783, and have accidentally re-derived some of the work in that thread. My above solution for flameshot also works on FreeCAD, but this is odd given it is already wrapped by the qt6 related stuff, as mentioned there.
