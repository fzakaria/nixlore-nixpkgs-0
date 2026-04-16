From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Thu, 16 Apr 2026 10:04:16 +0000
Message-ID: <510425.c4259154702@nixpkgs.nixlore.dev>
In-Reply-To: <510425@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#issuecomment-4259154702
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am debating on whether or not to put the `LD_LIBRARY_PATH+=wayland` in the wrapped or unwrapped version, as the unwrapped version doesn't launch at all without it.

This should be a case of the wrapped package, the idea of an unwrapped package is to remove all additional wrappers and be a minimal package.
