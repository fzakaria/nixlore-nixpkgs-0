From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add additional upstream units
Date: Thu, 01 Oct 2026 05:26:48 +0000
Message-ID: <565578.r5375308974@nixpkgs.nixlore.dev>
In-Reply-To: <565578@nixpkgs.nixlore.dev>
References: <565578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565578#pullrequestreview-5375308974
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM — verified both units install and rewrite correctly, and that `wants`/`after = [ "tailscale-online.target" ]` activates the wait service via the target's `Requires=`, so the opt-in path works as intended.

_Disclosure: review produced with AI assistance (OpenCode / DeepSeek V4.1 Flash)._

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
