From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pactl: command not found
Date: Sat, 30 May 2026 09:42:00 +0000
Message-ID: <525793.c4582445188@nixpkgs.nixlore.dev>
In-Reply-To: <525793@nixpkgs.nixlore.dev>
References: <525793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525793#issuecomment-4582445188
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, this is normal. Steam will call wpctl and pactl both if necessary, and the PATH lookup will pick the right thing.

If anyone has time/energy, please report upstream. Leaking error messages like that is lazy.
